import json
import os
import threading
import urllib.error
import urllib.request

from pypdf import PdfReader

from core.utils import get_db_connection

try:
    from google import genai
except ImportError:
    genai = None


TAG_PROMPT = """You are an academic document classification system.

Analyze the provided PDF text.

Identify:
1. Main subject
2. Important topics
3. Relevant keywords
4. Short document summary

Rules:
- Generate 3 to 10 relevant tags.
- Tags must describe actual PDF content.
- Make them simple, concise, and clear.
- Do not invent topics.
- Prefer standard academic terminology.
- Support both English and Bangla content.
- Avoid duplicate tags.
- Return structured JSON.  Example expected response:{
  \"subject\": \"Database Management\",
  \"tags\": [
    \"SQL\",
    \"Database Normalization\",
    \"ER Diagram\",
    \"Relational Database\",
    \"Primary Key\"
  ],
  \"summary\": \"Introduction to relational database concepts and SQL.\"
}

Return ONLY valid JSON with keys: subject, tags, summary."""


def extract_pdf_text(path, max_chars=15000):
    reader = PdfReader(path)
    parts = []
    total = 0
    for page in reader.pages:
        text = (page.extract_text() or "").strip()
        if not text:
            continue
        parts.append(text)
        total += len(text)
        if total >= max_chars:
            break
    return "\n".join(parts)[:max_chars].strip()


def _strip_code_fences(text):
    text = (text or "").strip()
    if text.startswith("```"):
        lines = text.splitlines()
        if lines and lines[0].startswith("```"):
            lines = lines[1:]
        if lines and lines[-1].strip() == "```":
            lines = lines[:-1]
        text = "\n".join(lines).strip()
    return text


def parse_tag_payload(raw):
    data = json.loads(_strip_code_fences(raw))
    if not isinstance(data, dict):
        raise ValueError("AI response must be a JSON object.")

    subject = str(data.get("subject") or "").strip()
    summary = str(data.get("summary") or "").strip()
    raw_tags = data.get("tags")
    if not subject or not summary or not isinstance(raw_tags, list):
        raise ValueError("AI response missing required fields.")

    tags = []
    seen = set()
    for item in raw_tags:
        tag = str(item or "").strip()
        key = tag.casefold()
        if not tag or key in seen:
            continue
        seen.add(key)
        tags.append(tag)
        if len(tags) == 10:
            break

    if len(tags) < 3:
        raise ValueError("AI response must include 3 to 10 tags.")

    return {"subject": subject[:255], "summary": summary, "tags": tags}


def _call_gemini(prompt):
    api_key = os.environ.get("GEMINI_API_KEY", "").strip()
    model = os.environ.get("GEMINI_MODEL", "gemini-2.5-flash").strip()
    if not api_key or genai is None:
        return None, "Gemini unavailable."
    client = genai.Client(api_key=api_key)
    response = client.models.generate_content(model=model, contents=prompt)
    text = getattr(response, "text", None)
    if not isinstance(text, str) or not text.strip():
        raise ValueError("Gemini returned an empty response.")
    return parse_tag_payload(text), {"provider": "gemini", "model": model}


def _call_openrouter(prompt):
    api_key = os.environ.get("OPENROUTER_API_KEY", "").strip()
    model = os.environ.get("OPENROUTER_MODEL", "openrouter/free").strip()
    if not api_key:
        raise ValueError("OPENROUTER_API_KEY is not configured.")
    payload = {
        "model": model,
        "messages": [
            {"role": "system", "content": "Return only valid JSON."},
            {"role": "user", "content": prompt},
        ],
    }
    req = urllib.request.Request(
        "https://openrouter.ai/api/v1/chat/completions",
        data=json.dumps(payload).encode("utf-8"),
        headers={
            "Authorization": f"Bearer {api_key}",
            "Content-Type": "application/json",
            "HTTP-Referer": os.environ.get("OPENROUTER_SITE_URL", ""),
            "X-Title": os.environ.get("OPENROUTER_APP_NAME", "Suggestion Hub"),
        },
        method="POST",
    )
    try:
        with urllib.request.urlopen(req, timeout=60) as response:
            body = json.loads(response.read().decode("utf-8"))
    except urllib.error.HTTPError as error:
        try:
            details = json.loads(error.read().decode("utf-8"))
        except Exception:
            details = {}
        message = (
            details.get("error", {}).get("message")
            if isinstance(details.get("error"), dict)
            else None
        ) or details.get("message") or str(error)
        raise ValueError(message)
    try:
        content = body["choices"][0]["message"]["content"]
    except Exception:
        raise ValueError("OpenRouter returned an invalid response.")
    if not isinstance(content, str) or not content.strip():
        raise ValueError("OpenRouter returned an empty response.")
    return parse_tag_payload(content), {"provider": "openrouter", "model": model}


def generate_note_tags(text):
    prompt = f"{TAG_PROMPT}\n\nPDF TEXT:\n{text[:15000]}"
    gemini_error = None
    try:
        result, meta = _call_gemini(prompt)
        if result:
            return result, meta
    except Exception as error:
        gemini_error = str(error)
    try:
        result, meta = _call_openrouter(prompt)
        return result, meta
    except Exception as error:
        if gemini_error:
            raise ValueError(f"Gemini failed: {gemini_error}; OpenRouter failed: {error}")
        raise


def upsert_note_ai_tags(note_id, *, status, subject=None, summary=None, tags=None, model_provider=None, model_name=None, error_message=None):
    conn = get_db_connection()
    try:
        with conn.cursor() as cursor:
            cursor.execute(
                """
                INSERT INTO note_ai_tags
                    (note_id, subject, summary, tags, status, model_provider, model_name, error_message)
                VALUES (%s, %s, %s, %s, %s, %s, %s, %s)
                ON DUPLICATE KEY UPDATE
                    subject = VALUES(subject),
                    summary = VALUES(summary),
                    tags = VALUES(tags),
                    status = VALUES(status),
                    model_provider = VALUES(model_provider),
                    model_name = VALUES(model_name),
                    error_message = VALUES(error_message)
                """,
                (
                    note_id,
                    subject,
                    summary,
                    json.dumps(tags or [], ensure_ascii=False),
                    status,
                    model_provider,
                    model_name,
                    (error_message or "")[:1000] or None,
                ),
            )
            conn.commit()
    finally:
        conn.close()


def tag_note_pdf(note_id, absolute_pdf_path):
    import logging
    logger = logging.getLogger(__name__)
    try:
        upsert_note_ai_tags(note_id, status="pending")
        text = extract_pdf_text(absolute_pdf_path)
        if not text.strip():
            upsert_note_ai_tags(note_id, status="failed", tags=[], error_message="No readable text found in PDF.")
            logger.warning("AI tagging failed for note %s: no readable text", note_id)
            return False
        result, meta = generate_note_tags(text)
        upsert_note_ai_tags(
            note_id,
            status="ready",
            subject=result["subject"],
            summary=result["summary"],
            tags=result["tags"],
            model_provider=meta["provider"],
            model_name=meta["model"],
            error_message=None,
        )
        return True
    except Exception as error:
        logger.exception("AI tagging failed for note %s", note_id)
        try:
            upsert_note_ai_tags(note_id, status="failed", tags=[], error_message=str(error))
        except Exception:
            logger.exception("Failed to persist AI tagging failure for note %s", note_id)
        return False


def start_note_ai_tagging(note_id, absolute_pdf_path):
    thread = threading.Thread(target=tag_note_pdf, args=(note_id, absolute_pdf_path), daemon=True)
    thread.start()
