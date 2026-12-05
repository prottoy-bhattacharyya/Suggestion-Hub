import os

from django.conf import settings
from django.core.management.base import BaseCommand

from ai.tagging import tag_note_pdf, upsert_note_ai_tags
from core.utils import get_db_connection


class Command(BaseCommand):
    help = "Generate AI tags for PDF notes whose note_ai_tags status is not ready."

    def add_arguments(self, parser):
        parser.add_argument("--note-id", type=int)
        parser.add_argument("--limit", type=int)
        parser.add_argument("--dry-run", action="store_true")

    def handle(self, *args, **options):
        conn = get_db_connection()
        try:
            with conn.cursor() as cursor:
                where = ["n.file_type = 'pdf'", "(t.status IS NULL OR t.status <> 'ready')"]
                params = []
                if options["note_id"]:
                    where.append("n.id = %s")
                    params.append(options["note_id"])

                sql = f"""
                    SELECT n.id, n.file, t.status
                    FROM notes n
                    LEFT JOIN note_ai_tags t ON t.note_id = n.id
                    WHERE {' AND '.join(where)}
                    ORDER BY n.id
                """
                if options["limit"]:
                    sql += " LIMIT %s"
                    params.append(options["limit"])

                cursor.execute(sql, params)
                rows = cursor.fetchall()
        finally:
            conn.close()

        self.stdout.write(f"Found {len(rows)} note(s) to process.")
        for note_id, file_path, status in rows:
            abs_path = os.path.normpath(os.path.join(settings.BASE_DIR, file_path))
            self.stdout.write(f"note={note_id} status={status or 'missing'} file={file_path}")
            if options["dry_run"]:
                continue
            if not os.path.isfile(abs_path):
                upsert_note_ai_tags(note_id, status="failed", tags=[], error_message="PDF file missing.")
                self.stdout.write(self.style.WARNING(f"  missing file: {abs_path}"))
                continue
            
            ok = tag_note_pdf(note_id, abs_path)  # updates note_ai_tags to ready/failed
            if ok:
                self.stdout.write(self.style.SUCCESS(f"  tagged note {note_id}"))
            else:
                self.stdout.write(self.style.ERROR(f"  failed to tag note {note_id}"))

        if options["dry_run"]:
            self.stdout.write(self.style.WARNING("Dry run; no changes made."))