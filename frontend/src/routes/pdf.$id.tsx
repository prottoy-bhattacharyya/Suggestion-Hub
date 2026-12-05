import { createFileRoute, Link, notFound, useNavigate } from "@tanstack/react-router";
import { useEffect, useRef, useState } from "react";
import {
  ArrowLeft,
  BookOpen,
  CalendarDays,
  CheckCircle2,
  Clapperboard,
  Download,
  ExternalLink,
  Eye,
  Flag,
  GraduationCap,
  LoaderCircle,
  MoreVertical,
  Pencil,
  Star,
  Users,
  MessageCircle,
  Send,
  Sparkles,
  Bot,
  X,
  RotateCcw,
  ArrowRight,
  Trash2,
} from "lucide-react";
import { StatusPill, Stars } from "@/components/PdfCard";
import { UserAvatar } from "@/components/UserAvatar";
import { VideoPlayer } from "@/components/video-player";
import {
  DropdownMenu,
  DropdownMenuContent,
  DropdownMenuItem,
  DropdownMenuTrigger,
} from "@/components/ui/dropdown-menu";
import {
  AlertDialog,
  AlertDialogAction,
  AlertDialogCancel,
  AlertDialogContent,
  AlertDialogDescription,
  AlertDialogFooter,
  AlertDialogHeader,
  AlertDialogTitle,
} from "@/components/ui/alert-dialog";
import { deleteNote, getCSRFToken } from "@/lib/utils";
import api from "@/lib/api";
import axios from "axios";

export const Route = createFileRoute("/pdf/$id")({
  loader: async ({ params }) => {
    const noteId = Number.parseInt(params.id.replace(/\D/g, ""), 10);

    if (!Number.isFinite(noteId)) {
      throw notFound();
    }

    try {
      const { data } = await api.get(`/notes/${noteId}/detail/`);
      return { note: data.note };
    } catch (error) {
      if (axios.isAxiosError(error) && error.response?.status === 403) {
        throw notFound();
      }
      throw notFound();
    }
  },

  head: ({ loaderData }) => ({
    meta: [
      { title: `${loaderData?.note.title ?? "PDF"} — Suggestion Hub` },
      {
        name: "description",
        content: loaderData?.note.description ?? "Course PDF",
      },
      { property: "og:title", content: loaderData?.note.title ?? "PDF" },
      {
        property: "og:description",
        content: loaderData?.note.description ?? "Course PDF",
      },
    ],
  }),

  component: PdfPage,
});

type NoteDetail = {
  id: number;
  title: string;
  description: string | null;
  type: "note" | "suggestion";
  intake: string;
  section: string | null;
  rating_avg: string;
  rating_count: number;
  view_count: number;
  views_today: number;
  created_at: string | null;
  review_status: "pending" | "approved" | "rejected";
  uploader_id: number;
  uploader_name: string;
  uploader_avatar_url?: string | null;
  course_id: number | null;
  course_code: string | null;
  is_owner: boolean;
  my_rating: number;
  file_url: string;
  file_type?: "pdf" | "video";
  ai_subject?: string | null;
  ai_summary?: string | null;
  ai_tags?: string[] | null;
  ai_tag_status?: "pending" | "ready" | "failed" | "skipped" | string | null;
};

type ViewResponse = {
  status: string;
  counted: boolean;
  view_count: number;
  views_today: number;
  reason?: string;
};

const viewRequests = new Map<number, Promise<ViewResponse | null>>();

async function recordView(noteId: number): Promise<ViewResponse | null> {
  try {
    const csrfToken = await getCSRFToken();
    const { data } = await api.post<ViewResponse>(
      `/notes/${noteId}/view/`,
      {},
      {
        headers: {
          "Content-Type": "application/json",
          Accept: "application/json",
          ...(csrfToken ? { "X-CSRFToken": csrfToken } : {}),
        },
      },
    );
    return data.status === "success" ? data : null;
  } catch (error) {
    console.error("View tracking failed:", error);
    return null;
  }
}

type Comment = {
  id: number;
  user_id: number;
  commenter_name: string;
  avatar_url?: string | null;
  comment: string;
  created_at: string;
};

type AiMessage = {
  id: number;
  role: "user" | "assistant";
  text: string;
};

const REASONS = ["Wrong content", "Copyright", "Inappropriate", "Corrupted file", "Duplicate"];

/* ---- Pointer lights: a soft glow that follows the mouse across a card ---- */

function spot(e: React.PointerEvent<HTMLElement>) {
  if (e.pointerType !== "mouse") return;

  const el = e.currentTarget;
  const r = el.getBoundingClientRect();
  el.style.setProperty("--mx", `${e.clientX - r.left}px`);
  el.style.setProperty("--my", `${e.clientY - r.top}px`);
}

function unspot(e: React.PointerEvent<HTMLElement>) {
  const el = e.currentTarget;
  el.style.setProperty("--mx", "-999px");
  el.style.setProperty("--my", "-999px");
}

function buttonLight(e: React.PointerEvent<HTMLElement>) {
  const el = e.currentTarget;
  const r = el.getBoundingClientRect();
  el.style.setProperty("--bx", `${e.clientX - r.left}px`);
  el.style.setProperty("--by", `${e.clientY - r.top}px`);
}

const STYLES = `
  .pdf-orb { position: absolute; border-radius: 9999px; filter: blur(70px); animation: pdf-float 18s ease-in-out infinite; }
  .pdf-orb-a { width: 28rem; height: 28rem; left: -9rem; top: 4%; background: hsl(var(--primary) / .16); }
  .pdf-orb-b { width: 24rem; height: 24rem; right: -8rem; top: 38%; background: hsl(var(--primary) / .12); animation-delay: -7s; animation-direction: alternate-reverse; }
  @keyframes pdf-float {
    0%, 100% { transform: translate3d(0, 0, 0) scale(1); }
    50% { transform: translate3d(34px, -26px, 0) scale(1.08); }
  }
  .pdf-spot {
    position: absolute;
    inset: 0;
    background: radial-gradient(600px circle at var(--px, 40%) var(--py, 10%), hsl(var(--primary) / .09), transparent 65%);
  }

  .pdf-rise { opacity: 0; animation: pdf-rise .7s cubic-bezier(.2, .8, .2, 1) forwards; }
  @keyframes pdf-rise {
    from { opacity: 0; transform: translateY(16px); }
    to { opacity: 1; transform: none; }
  }

  /* Cards: layered shadow, a light inside and a glowing edge that follow the mouse */
  .pdf-card {
    position: relative;
    overflow: hidden;
    box-shadow:
      0 30px 60px -24px hsl(var(--primary) / .22),
      0 2px 6px rgb(0 0 0 / .07),
      inset 0 1px 0 rgb(255 255 255 / .08);
    transition: box-shadow .3s;
  }
  .pdf-card::before {
    content: "";
    position: absolute;
    inset: 0;
    z-index: 0;
    border-radius: inherit;
    pointer-events: none;
    background: radial-gradient(380px circle at var(--mx, -999px) var(--my, -999px), hsl(var(--primary) / .09), transparent 60%);
  }
  .pdf-card::after {
    content: "";
    position: absolute;
    inset: 0;
    z-index: 2;
    border-radius: inherit;
    padding: 1px;
    pointer-events: none;
    background: radial-gradient(240px circle at var(--mx, -999px) var(--my, -999px), hsl(var(--primary) / .7), transparent 70%);
    -webkit-mask: linear-gradient(#000 0 0) content-box, linear-gradient(#000 0 0);
    -webkit-mask-composite: xor;
    mask: linear-gradient(#000 0 0) content-box exclude, linear-gradient(#000 0 0);
  }

  .pdf-btn { position: relative; overflow: hidden; }
  .pdf-btn::before {
    content: "";
    position: absolute;
    inset: 0;
    background: radial-gradient(130px circle at var(--bx, 50%) var(--by, 50%), rgb(255 255 255 / .35), transparent 60%);
    opacity: 0;
    transition: opacity .25s;
  }
  .pdf-btn:hover::before { opacity: 1; }

  .pdf-star-on { animation: pdf-star .4s cubic-bezier(.2, 1.8, .4, 1); }
  @keyframes pdf-star {
    0% { transform: scale(.6) rotate(-20deg); }
    100% { transform: none; }
  }

  .pdf-chip { transition: transform .2s, background-color .2s, box-shadow .2s; }
  .pdf-chip:hover { transform: translateY(-2px); box-shadow: 0 8px 16px -8px hsl(var(--primary) / .5); }

  .pdf-skel { background: linear-gradient(90deg, hsl(var(--secondary)) 25%, hsl(var(--muted)) 50%, hsl(var(--secondary)) 75%); background-size: 200% 100%; animation: pdf-skel 1.4s linear infinite; }
  @keyframes pdf-skel { to { background-position: -200% 0; } }

  .pdf-title {
    background: linear-gradient(100deg, hsl(var(--foreground)) 55%, hsl(var(--primary)) 130%);
    -webkit-background-clip: text;
    background-clip: text;
    color: transparent;
  }

  @media (prefers-reduced-motion: reduce) {
    .pdf-orb, .pdf-skel { animation: none; }
    .pdf-rise, .pdf-star-on { animation: none; opacity: 1; }
    .pdf-chip:hover { transform: none; }
  }
`;

function renderInlineMarkdown(text: string) {
  const parts = text.split(/(\*\*[^*]+\*\*|`[^`]+`)/g);

  return parts.map((part, index) => {
    if (part.startsWith("**") && part.endsWith("**")) {
      return <strong key={index}>{part.slice(2, -2)}</strong>;
    }

    if (part.startsWith("`") && part.endsWith("`")) {
      return (
        <code
          key={index}
          className="rounded-md bg-background/70 px-1.5 py-0.5 font-mono text-[0.9em]"
        >
          {part.slice(1, -1)}
        </code>
      );
    }

    return <span key={index}>{part}</span>;
  });
}

function MarkdownText({ text }: { text: string }) {
  const lines = text.replace(/\r/g, "").split("\n");
  const blocks: React.ReactNode[] = [];
  let index = 0;

  while (index < lines.length) {
    const line = lines[index]?.trim();

    if (!line) {
      index++;
      continue;
    }

    const heading = line.match(/^(#{1,3})\s+(.+)$/);
    if (heading) {
      const headingText = heading[2] ?? "";
      const level = heading[1]?.length ?? 1;
      const headingClass =
        level === 1
          ? "mt-4 text-base font-bold"
          : level === 2
            ? "mt-3 text-sm font-bold"
            : "mt-3 text-sm font-semibold";

      blocks.push(
        <p key={`heading-${index}`} className={headingClass}>
          {renderInlineMarkdown(headingText)}
        </p>,
      );
      index++;
      continue;
    }

    if (/^[-*+]\s+/.test(line)) {
      const items: string[] = [];
      while (index < lines.length) {
        const bullet = lines[index]?.trim().match(/^[-*+]\s+(.+)$/);
        if (!bullet) break;
        items.push(bullet[1] ?? "");
        index++;
      }
      blocks.push(
        <ul key={`bullets-${index}`} className="my-2 list-disc space-y-1 pl-5 marker:text-primary">
          {items.map((item, itemIndex) => (
            <li key={itemIndex}>{renderInlineMarkdown(item)}</li>
          ))}
        </ul>,
      );
      continue;
    }

    if (/^\d+[.)]\s+/.test(line)) {
      const items: string[] = [];
      while (index < lines.length) {
        const numbered = lines[index]?.trim().match(/^\d+[.)]\s+(.+)$/);
        if (!numbered) break;
        items.push(numbered[1] ?? "");
        index++;
      }
      blocks.push(
        <ol
          key={`numbers-${index}`}
          className="my-2 list-decimal space-y-1 pl-5 marker:font-semibold marker:text-primary"
        >
          {items.map((item, itemIndex) => (
            <li key={itemIndex}>{renderInlineMarkdown(item)}</li>
          ))}
        </ol>,
      );
      continue;
    }

    const paragraphLines: string[] = [line];
    index++;
    while (
      index < lines.length &&
      lines[index]?.trim() &&
      !/^([-*+]\s+|\d+[.)]\s+|#{1,3}\s+)/.test(lines[index]?.trim() ?? "")
    ) {
      paragraphLines.push(lines[index]?.trim() ?? "");
      index++;
    }
    blocks.push(
      <p key={`paragraph-${index}`} className="my-2 first:mt-0 last:mb-0 leading-6">
        {renderInlineMarkdown(paragraphLines.join(" "))}
      </p>,
    );
  }

  return <div>{blocks}</div>;
}

function CommentsSection({ noteId }: { noteId: number }) {
  const [comments, setComments] = useState<Comment[]>([]);
  const [commentText, setCommentText] = useState("");
  const [commentsLoading, setCommentsLoading] = useState(true);
  const [commentSubmitting, setCommentSubmitting] = useState(false);
  const [commentsError, setCommentsError] = useState("");
  const [commentSuccess, setCommentSuccess] = useState("");

  async function fetchComments() {
    setCommentsLoading(true);
    setCommentsError("");

    try {
      const response = await api.get("/social/comments/", {
        params: {
          note_id: noteId,
        },
      });

      if (response.data.status === "success") {
        setComments(response.data.comments ?? []);
      } else {
        setCommentsError("Could not load comments.");
      }
    } catch (error: unknown) {
      console.error("Failed to fetch comments:", error);

      if (axios.isAxiosError(error)) {
        setCommentsError(
          error.response?.data?.error ??
            error.response?.data?.detail ??
            "Could not load comments. Please try again.",
        );
      } else {
        setCommentsError("An unexpected error occurred.");
      }
    } finally {
      setCommentsLoading(false);
    }
  }

  useEffect(() => {
    void fetchComments();
  }, [noteId]);

  async function handleCommentSubmit(event: React.FormEvent<HTMLFormElement>) {
    event.preventDefault();

    const trimmedComment = commentText.trim();

    if (!trimmedComment || commentSubmitting) return;

    setCommentSubmitting(true);
    setCommentsError("");
    setCommentSuccess("");

    try {
      const csrfToken = await getCSRFToken();

      const formData = new FormData();
      formData.append("note_id", String(noteId));
      formData.append("comment_text", trimmedComment);

      await api.post("/social/comments/", formData, {
        headers: {
          Accept: "application/json",
          ...(csrfToken ? { "X-CSRFToken": csrfToken } : {}),
        },
      });

      setCommentText("");
      setCommentSuccess("Your comment was posted successfully.");

      await fetchComments();
    } catch (error: unknown) {
      console.error("Failed to post comment:", error);

      if (axios.isAxiosError(error)) {
        setCommentsError(
          error.response?.data?.error ??
            error.response?.data?.detail ??
            "Could not post your comment. Please try again.",
        );
      } else {
        setCommentsError("An unexpected error occurred.");
      }
    } finally {
      setCommentSubmitting(false);
    }
  }

  function formatCommentDate(date: string) {
    const parsedDate = new Date(date.includes("T") ? date : date.replace(" ", "T") + "Z");

    if (Number.isNaN(parsedDate.getTime())) {
      return date;
    }

    return parsedDate.toLocaleString(undefined, {
      year: "numeric",
      month: "short",
      day: "numeric",
      hour: "numeric",
      minute: "2-digit",
    });
  }

  return (
    <section
      className="pdf-card pdf-rise rounded-3xl border border-border/60 bg-card p-5 sm:p-7"
      style={{ animationDelay: "300ms" }}
      onPointerMove={spot}
      onPointerLeave={unspot}
    >
      {/* Section heading */}
      <div className="relative mb-6 flex items-center justify-between gap-3">
        <div>
          <div className="flex items-center gap-2">
            <span className="grid h-9 w-9 place-items-center rounded-xl bg-primary/10 text-primary">
              <MessageCircle className="h-5 w-5" />
            </span>
            <h2 className="text-xl font-semibold tracking-tight">Comments</h2>
          </div>

          <p className="mt-2 text-sm text-muted-foreground">
            Discuss this material, ask questions, and help other students.
          </p>
        </div>

        <span className="shrink-0 rounded-full border border-border/60 bg-secondary px-3 py-1 text-xs font-semibold tabular-nums">
          {comments.length} {comments.length === 1 ? "comment" : "comments"}
        </span>
      </div>

      {/* Add comment form */}
      <form onSubmit={handleCommentSubmit} className="relative mb-7">
        <label htmlFor="comment-text" className="mb-2 block text-sm font-medium">
          Write a comment
        </label>

        <textarea
          id="comment-text"
          value={commentText}
          onChange={(event) => setCommentText(event.target.value)}
          placeholder="Share your thoughts or ask a question..."
          rows={3}
          maxLength={2000}
          disabled={commentSubmitting}
          className="w-full resize-none rounded-2xl border border-border bg-background px-4 py-3 text-sm outline-none transition-all placeholder:text-muted-foreground focus:border-primary/50 focus:ring-4 focus:ring-primary/10 disabled:opacity-60"
        />

        <div className="mt-2 flex items-center justify-between gap-3">
          <span className="text-xs tabular-nums text-muted-foreground">{commentText.length}/2000</span>

          <button
            type="submit"
            disabled={!commentText.trim() || commentSubmitting}
            onPointerMove={buttonLight}
            className="pdf-btn inline-flex items-center gap-2 rounded-full bg-primary px-5 py-2.5 text-sm font-medium text-primary-foreground shadow-lg shadow-primary/25 transition-all hover:-translate-y-0.5 active:translate-y-0 active:scale-95 disabled:cursor-not-allowed disabled:opacity-50 disabled:shadow-none disabled:hover:translate-y-0"
          >
            <span className="relative z-10 inline-flex items-center gap-2">
              {commentSubmitting ? (
                <>
                  <LoaderCircle className="h-4 w-4 animate-spin" />
                  Posting...
                </>
              ) : (
                <>
                  <Send className="h-4 w-4" />
                  Post comment
                </>
              )}
            </span>
          </button>
        </div>
      </form>

      {/* Success message */}
      {commentSuccess && (
        <div className="relative mb-4 rounded-xl border border-success/30 bg-success/5 p-3 text-sm text-success">
          {commentSuccess}
        </div>
      )}

      {/* Error message */}
      {commentsError && (
        <div
          role="alert"
          className="relative mb-4 rounded-xl border border-destructive/30 bg-destructive/5 p-3 text-sm text-destructive"
        >
          {commentsError}

          <button
            type="button"
            onClick={fetchComments}
            disabled={commentsLoading}
            className="ml-2 font-semibold underline"
          >
            Try again
          </button>
        </div>
      )}

      {/* Comments list */}
      <div className="relative space-y-4">
        {commentsLoading ? (
          <div className="space-y-3" aria-busy="true" aria-label="Loading comments">
            {[0, 1].map((i) => (
              <div key={i} className="flex gap-3 rounded-2xl border border-border/50 p-4">
                <div className="pdf-skel size-10 rounded-xl" />
                <div className="flex-1 space-y-2">
                  <div className="pdf-skel h-3 w-1/4 rounded" />
                  <div className="pdf-skel h-3 w-3/4 rounded" />
                </div>
              </div>
            ))}
          </div>
        ) : comments.length === 0 ? (
          <div className="rounded-2xl border border-dashed border-border py-10 text-center">
            <MessageCircle className="mx-auto h-8 w-8 text-muted-foreground/50" />

            <p className="mt-3 text-sm font-medium">No comments yet</p>

            <p className="mt-1 text-xs text-muted-foreground">
              Be the first to start a discussion.
            </p>
          </div>
        ) : (
          comments.map((comment, i) => {
            return (
              <article
                key={comment.id}
                className="pdf-rise flex gap-3 rounded-2xl border border-border/50 bg-background/50 p-4 transition-all hover:border-primary/25 hover:bg-background hover:shadow-lg hover:shadow-primary/5"
                style={{ animationDelay: `${Math.min(i, 8) * 60}ms` }}
              >
                <Link
                  to="/profile/$id"
                  params={{ id: String(comment.user_id) }}
                  aria-label={`View ${comment.commenter_name}'s profile`}
                  className="shrink-0 transition-transform hover:scale-105"
                >
                  <UserAvatar
                    name={comment.commenter_name}
                    src={comment.avatar_url}
                    className="size-10 rounded-xl text-sm ring-2 ring-primary/10"
                  />
                </Link>

                <div className="min-w-0 flex-1">
                  <div className="flex flex-wrap items-center justify-between gap-2 hover:gap-3 transition-all">
                    <Link
                      to="/profile/$id"
                      params={{ id: String(comment.user_id) }}
                      className="text-sm font-semibold transition-colors hover:text-primary"
                    >
                      {comment.commenter_name}
                    </Link>

                    <time className="text-xs text-muted-foreground">
                      {formatCommentDate(comment.created_at)}
                    </time>
                  </div>

                  <p className="mt-2 whitespace-pre-wrap break-words text-sm leading-relaxed text-muted-foreground">
                    {comment.comment}
                  </p>
                </div>
              </article>
            );
          })
        )}
      </div>
    </section>
  );
}

function PdfPage() {
  const loader = Route.useLoaderData();
  const navigate = useNavigate();
  const note: NoteDetail = loader.note;

  const stageRef = useRef<HTMLDivElement>(null);
  const asideRef = useRef<HTMLElement>(null);
  const [canStick, setCanStick] = useState(true);

  const [ratingAvg, setRatingAvg] = useState(note.rating_avg);
  const [ratingCount, setRatingCount] = useState(note.rating_count);
  const [myRating, setMyRating] = useState(note.my_rating);
  const [viewCount, setViewCount] = useState(note.view_count ?? 0);
  const [viewsToday, setViewsToday] = useState(note.views_today ?? 0);
  const [hoverRating, setHoverRating] = useState(0);
  const [ratingLoading, setRatingLoading] = useState(false);
  const [ratingError, setRatingError] = useState("");

  const [reportFormOpen, setReportFormOpen] = useState(false);
  const [reportReason, setReportReason] = useState(REASONS[0]);
  const [reportDetail, setReportDetail] = useState("");
  const [reportSent, setReportSent] = useState(false);
  const [reportLoading, setReportLoading] = useState(false);
  const [reportError, setReportError] = useState("");
  const [deleteLoading, setDeleteLoading] = useState(false);
  const [deleteError, setDeleteError] = useState("");
  const [deleteDialogOpen, setDeleteDialogOpen] = useState(false);
  const [aiOpen, setAiOpen] = useState(false);
  const [aiQuestion, setAiQuestion] = useState("");
  const [aiLoading, setAiLoading] = useState(false);
  const [aiMessages, setAiMessages] = useState<AiMessage[]>([]);
  const [theater, setTheater] = useState(false);

  const isVideo = note.file_type === "video";
  const wide = isVideo && theater;

  useEffect(() => {
    setViewCount(note.view_count ?? 0);
    setViewsToday(note.views_today ?? 0);
  }, [note.id, note.view_count, note.views_today]);

  useEffect(() => {
    let active = true;
    if (!viewRequests.has(note.id)) {
      viewRequests.set(note.id, recordView(note.id));
    }
    viewRequests.get(note.id)?.then((data) => {
      if (!active || !data) return;
      setViewCount(data.view_count);
      setViewsToday(data.views_today);
    });
    return () => {
      active = false;
    };
  }, [note.id]);

  useEffect(() => {
    if (!aiOpen) return;

    function handleEscape(event: KeyboardEvent) {
      if (event.key === "Escape") setAiOpen(false);
    }

    window.addEventListener("keydown", handleEscape);
    return () => window.removeEventListener("keydown", handleEscape);
  }, [aiOpen]);

  // A sticky column taller than the screen can't be scrolled to its bottom,
  // so only pin the details column when it fits.
  useEffect(() => {
    const el = asideRef.current;
    if (!el) return;

    const check = () => setCanStick(el.offsetHeight <= window.innerHeight - 120);
    check();

    const observer = new ResizeObserver(check);
    observer.observe(el);
    window.addEventListener("resize", check);

    return () => {
      observer.disconnect();
      window.removeEventListener("resize", check);
    };
  }, []);

  function onStageMove(event: React.PointerEvent<HTMLDivElement>) {
    const stage = stageRef.current;
    if (!stage) return;

    const r = stage.getBoundingClientRect();
    stage.style.setProperty("--px", `${event.clientX - r.left}px`);
    stage.style.setProperty("--py", `${event.clientY - r.top}px`);
  }

  const canRate = !note.is_owner && note.review_status === "approved";

  async function handleRate(stars: number) {
    if (ratingLoading || !canRate) return;

    setRatingLoading(true);
    setRatingError("");

    try {
      const csrfToken = await getCSRFToken();

      const response = await api.post(
        `/notes/${note.id}/rate/`,
        { stars },
        {
          headers: {
            "Content-Type": "application/json",
            Accept: "application/json",
            ...(csrfToken ? { "X-CSRFToken": csrfToken } : {}),
          },
        },
      );

      setMyRating(response.data.my_rating);
      setRatingAvg(response.data.rating_avg);
      setRatingCount(response.data.rating_count);
    } catch (error: unknown) {
      console.error("Rating failed:", error);

      if (axios.isAxiosError(error)) {
        setRatingError(
          error.response?.data?.error ??
            error.response?.data?.detail ??
            "Could not save your rating. Please try again.",
        );
      } else {
        setRatingError("An unexpected error occurred.");
      }
    } finally {
      setRatingLoading(false);
    }
  }

  async function handleReportSubmit(event: React.FormEvent<HTMLFormElement>) {
    event.preventDefault();

    if (reportLoading) return;

    setReportLoading(true);
    setReportError("");

    try {
      const csrfToken = await getCSRFToken();

      await api.post(
        `/notes/${note.id}/report/`,
        { reason: reportReason, detail: reportDetail.trim() },
        {
          headers: {
            "Content-Type": "application/json",
            Accept: "application/json",
            ...(csrfToken ? { "X-CSRFToken": csrfToken } : {}),
          },
        },
      );

      setReportSent(true);
    } catch (error: unknown) {
      console.error("Report failed:", error);

      if (axios.isAxiosError(error)) {
        setReportError(
          error.response?.data?.error ??
            error.response?.data?.detail ??
            "Could not send the report. Please try again.",
        );
      } else {
        setReportError("An unexpected error occurred.");
      }
    } finally {
      setReportLoading(false);
    }
  }

  function openUpdatePage() {
    if (!note.is_owner) return;

    navigate({
      to: "/pdf/$id/update",
      params: { id: String(note.id) },
    });
  }

  async function handleDelete() {
    if (!note.is_owner || deleteLoading) return;

    setDeleteLoading(true);
    setDeleteError("");

    try {
      await deleteNote(note.id);
      setDeleteDialogOpen(false);
      navigate({
        to: "/profile/$id",
        params: { id: String(note.uploader_id) },
      });
    } catch (error: unknown) {
      console.error("Delete failed:", error);

      if (axios.isAxiosError(error)) {
        setDeleteError(
          error.response?.data?.error ??
            error.response?.data?.detail ??
            "Could not delete this note. Please try again.",
        );
      } else if (error instanceof Error) {
        setDeleteError(error.message);
      } else {
        setDeleteError("An unexpected error occurred.");
      }
    } finally {
      setDeleteLoading(false);
    }
  }

  async function submitAiQuestion(question: string) {
    const trimmedQuestion = question.trim();
    if (!trimmedQuestion || aiLoading) return;

    setAiQuestion("");
    setAiLoading(true);

    const userMessage: AiMessage = {
      id: Date.now(),
      role: "user",
      text: trimmedQuestion,
    };

    setAiMessages((messages) => [...messages, userMessage]);

    try {
      const response = await api.get("/ai/ask/", {
        params: {
          note_id: note.id,
          question: trimmedQuestion,
        },
      });

      const answer: AiMessage = {
        id: Date.now() + 1,
        role: "assistant",
        text:
          typeof response.data.answer === "string"
            ? response.data.answer
            : "The AI returned an empty response. Please try again.",
      };
      setAiMessages((messages) => [...messages, answer]);
    } catch (error: unknown) {
      let message = "I could not answer that question. Please try again.";

      if (axios.isAxiosError(error)) {
        message =
          error.response?.data?.error ??
          error.response?.data?.detail ??
          error.response?.data?.message ??
          (error.response?.status === 401
            ? "Please log in to ask questions about this PDF."
            : message);
      }

      setAiMessages((messages) => [
        ...messages,
        {
          id: Date.now() + 1,
          role: "assistant",
          text: message,
        },
      ]);
    } finally {
      setAiLoading(false);
    }
  }

  function handleAiSubmit(event: React.FormEvent<HTMLFormElement>) {
    event.preventDefault();

    const question = aiQuestion.trim();
    if (!question || aiLoading) return;
    submitAiQuestion(question);
  }

  function askSuggestedQuestion(question: string) {
    submitAiQuestion(question);
  }

  const avg = Number(ratingAvg);
  const activeStars = hoverRating || myRating;
  const starLabels = ["", "Poor", "Fair", "Good", "Great", "Excellent"];

  const formattedDate = note.created_at
    ? new Date(note.created_at).toLocaleDateString(undefined, {
        year: "numeric",
        month: "short",
        day: "numeric",
      })
    : null;

  const meta = [
    { icon: GraduationCap, label: "Intake", value: note.intake },
    { icon: Users, label: "Section", value: note.section },
    { icon: CalendarDays, label: "Uploaded", value: formattedDate },
    { icon: Eye, label: "Views", value: viewCount.toLocaleString() },
  ].filter((m) => m.value);

  const showTags =
    (note.ai_tag_status === "ready" &&
      ((note.ai_tags && note.ai_tags.length > 0) || note.ai_subject || note.ai_summary)) ||
    note.ai_tag_status === "pending";

  return (
    <div
      ref={stageRef}
      className="relative isolate overflow-hidden"
      onPointerMove={onStageMove}
    >
      <style>{STYLES}</style>

      {/* Ambient lights behind the page */}
      <div className="pointer-events-none absolute inset-0 -z-10" aria-hidden="true">
        <div className="pdf-spot" />
        <div className="pdf-orb pdf-orb-a" />
        <div className="pdf-orb pdf-orb-b" />
      </div>

      <div className="mx-auto max-w-7xl px-4 py-10 sm:px-6 lg:py-14">
        <Link
          to="/feeds"
          className="pdf-rise group mb-6 inline-flex items-center gap-1.5 rounded-full border border-border/60 bg-card/70 px-3.5 py-1.5 text-sm text-muted-foreground backdrop-blur transition-all hover:-translate-x-0.5 hover:border-primary/30 hover:text-foreground"
        >
          <ArrowLeft className="h-4 w-4 transition-transform group-hover:-translate-x-0.5" /> Back to feed
        </Link>

        <div
          className={`grid items-start gap-8 ${
            wide
              ? "lg:grid-cols-1"
              : "lg:grid-cols-[minmax(0,1fr)_360px] lg:grid-rows-[auto_1fr]"
          }`}
        >
          {/* PDF / video preview (left column, first row) */}
          <div className="min-w-0 lg:col-start-1 lg:row-start-1">
            <div
              className="pdf-card pdf-rise rounded-3xl border border-border/60 bg-card"
              style={{ animationDelay: "60ms" }}
              onPointerMove={spot}
              onPointerLeave={unspot}
            >
              <div className="relative z-10 flex items-center justify-between gap-3 border-b border-border/60 bg-card/80 px-5 py-3 backdrop-blur">
                <div className="flex min-w-0 items-center gap-2.5">
                  <div className="grid h-9 w-9 shrink-0 place-items-center rounded-xl bg-primary text-primary-foreground shadow-lg shadow-primary/30">
                    {isVideo ? <Clapperboard className="h-4 w-4" /> : <BookOpen className="h-4 w-4" />}
                  </div>
                  <div className="min-w-0">
                    <span className="block truncate text-sm font-semibold">{note.title}</span>
                    <span className="block text-[10px] font-medium uppercase tracking-[0.14em] text-muted-foreground">
                      {isVideo ? "Video lesson" : "PDF document"}
                    </span>
                  </div>
                </div>

                <div className="flex shrink-0 items-center gap-1">
                  {note.file_type !== "video" && (
                    <button
                      type="button"
                      onClick={() => setAiOpen(true)}
                      onPointerMove={buttonLight}
                      className="pdf-btn inline-flex h-9 items-center gap-1.5 rounded-full bg-primary/10 px-3.5 text-xs font-semibold text-primary transition-all hover:bg-primary/20 active:scale-95"
                    >
                      <span className="relative z-10 inline-flex items-center gap-1.5">
                        <Sparkles className="h-4 w-4" /> Ask AI
                      </span>
                    </button>
                  )}
                  <a
                    href={note.file_url}
                    download
                    aria-label={isVideo ? "Download video" : "Download PDF"}
                    className="grid h-9 w-9 place-items-center rounded-full text-muted-foreground transition-all hover:bg-muted hover:text-foreground active:scale-90"
                  >
                    <Download className="h-4 w-4" />
                  </a>

                  <a
                    href={note.file_url}
                    target="_blank"
                    rel="noopener noreferrer"
                    aria-label="Open full screen"
                    className="grid h-9 w-9 place-items-center rounded-full text-muted-foreground transition-all hover:bg-muted hover:text-foreground active:scale-90"
                  >
                    <ExternalLink className="h-4 w-4" />
                  </a>
                </div>
              </div>

              <div className="relative z-10 p-3 sm:p-4">
                {isVideo ? (
                  <VideoPlayer
                    key={note.id}
                    src={note.file_url}
                    title={note.title}
                    noteId={note.id}
                    theater={theater}
                    onToggleTheater={() => setTheater((value) => !value)}
                  />
                ) : (
                  <iframe
                    src={note.file_url}
                    title={note.title}
                    className="aspect-[3/4] max-h-[80vh] min-h-[500px] w-full rounded-2xl bg-muted ring-1 ring-border/60"
                  >
                    <p>
                      Your browser cannot display PDFs.{" "}
                      <a href={note.file_url} target="_blank" rel="noopener noreferrer">
                        Open it here instead.
                      </a>
                    </p>
                  </iframe>
                )}
              </div>
            </div>
          </div>

          {/* Info, rating and report */}
          <aside
            ref={asideRef}
            className={`space-y-5 ${
              wide
                ? "lg:grid lg:grid-cols-2 lg:items-start lg:gap-5 lg:space-y-0"
                : `lg:col-start-2 lg:row-span-2 lg:row-start-1 ${canStick ? "lg:sticky lg:top-24" : ""}`
            }`}
          >
            <div
              className="pdf-card pdf-rise rounded-3xl border border-border/60 bg-card p-6"
              style={{ animationDelay: "140ms" }}
              onPointerMove={spot}
              onPointerLeave={unspot}
            >
              <div className="pointer-events-none absolute -right-16 -top-16 h-40 w-40 rounded-full bg-primary/15 blur-3xl" />

              <div className="relative flex flex-wrap gap-2">
                {note.course_code && (
                  <span className="rounded-full border border-primary/20 bg-primary/5 px-3 py-0.5 text-[11px] font-semibold uppercase tracking-[0.14em] text-primary">
                    {note.course_code}
                  </span>
                )}

                <span
                  className={`rounded-full px-3 py-0.5 text-[11px] font-semibold uppercase tracking-[0.14em] ${
                    note.type === "note"
                      ? "bg-secondary text-secondary-foreground"
                      : "bg-highlight/25 text-foreground"
                  }`}
                >
                  {note.type}
                </span>

                {note.review_status !== "approved" && <StatusPill status={note.review_status} />}
              </div>

              <h1 className="pdf-title relative mt-4 text-balance text-2xl font-semibold leading-tight tracking-tight sm:text-3xl">
                {note.title}
              </h1>

              {note.description && (
                <p className="relative mt-3 text-sm leading-relaxed text-muted-foreground">
                  {note.description}
                </p>
              )}

              {showTags ? (
                <div className="relative mt-5 rounded-2xl border border-border/60 bg-background/60 p-4 backdrop-blur">
                  <div className="flex items-center gap-2 text-[11px] font-semibold uppercase tracking-[0.14em] text-muted-foreground">
                    <Sparkles className="h-3.5 w-3.5 text-primary" />
                    AI tags
                    {note.ai_tag_status === "pending" && <span className="font-normal normal-case tracking-normal">(generating...)</span>}
                  </div>
                  {note.ai_tag_status === "pending" && (
                    <div className="mt-3 flex flex-wrap gap-1.5" aria-hidden="true">
                      {[56, 80, 64, 72].map((w) => (
                        <span key={w} className="pdf-skel h-5 rounded-full" style={{ width: w }} />
                      ))}
                    </div>
                  )}
                  {note.ai_subject && (
                    <p className="mt-2 text-sm font-medium text-foreground">{note.ai_subject}</p>
                  )}
                  {note.ai_summary && (
                    <p className="mt-1 text-sm leading-relaxed text-muted-foreground">{note.ai_summary}</p>
                  )}
                  {note.ai_tags && note.ai_tags.length > 0 && (
                    <div className="mt-3 flex flex-wrap gap-1.5">
                      {note.ai_tags.map((tag) => (
                        <span key={tag} className="pdf-chip cursor-default rounded-full border border-primary/15 bg-primary/10 px-2.5 py-1 text-[10px] font-medium text-primary">
                          {tag}
                        </span>
                      ))}
                    </div>
                  )}
                </div>
              ) : null}

              {/* Rating summary */}
              <div className="relative mt-5 flex items-center gap-3">
                <span className="font-display text-4xl font-semibold tabular-nums">
                  {avg > 0 ? avg.toFixed(1) : "—"}
                </span>

                <div>
                  <Stars value={avg} />
                  <p className="mt-0.5 text-xs text-muted-foreground">
                    {ratingCount > 0
                      ? `${ratingCount} rating${ratingCount === 1 ? "" : "s"}`
                      : "No ratings yet"}
                  </p>
                  <p className="mt-0.5 text-xs text-muted-foreground">
                    {viewCount.toLocaleString()} view{viewCount === 1 ? "" : "s"}
                    {viewsToday > 0 ? ` · ${viewsToday} today` : ""}
                  </p>
                </div>
              </div>

              {meta.length > 0 && (
                <dl className="relative mt-5 grid grid-cols-3 gap-2">
                  {meta.map(({ icon: Icon, label, value }) => (
                    <div
                      key={label}
                      className="rounded-2xl border border-border/60 bg-background/60 px-3 py-2.5 transition-all hover:-translate-y-0.5 hover:border-primary/30 hover:shadow-md hover:shadow-primary/10"
                    >
                      <dt className="flex items-center gap-1 text-[10px] uppercase tracking-[0.12em] text-muted-foreground">
                        <Icon className="h-3 w-3" /> {label}
                      </dt>
                      <dd className="mt-1 truncate text-sm font-medium">{value}</dd>
                    </div>
                  ))}
                </dl>
              )}

              {/* Uploader */}
              <Link
                to="/profile/$id"
                params={{ id: String(note.uploader_id) }}
                className="group relative mt-5 flex items-center gap-3 rounded-2xl border border-border/60 bg-background/60 p-3 transition-all hover:-translate-y-0.5 hover:border-primary/30 hover:bg-primary/5 hover:shadow-lg hover:shadow-primary/10"
              >
                <UserAvatar
                  name={note.uploader_name}
                  src={note.uploader_avatar_url}
                  className="size-10 rounded-xl text-sm ring-2 ring-primary/10 transition-transform group-hover:scale-105"
                />

                <div className="min-w-0 flex-1">
                  <p className="text-[10px] uppercase tracking-[0.12em] text-muted-foreground">
                    Uploaded by
                  </p>
                  <p className="truncate text-sm font-semibold">{note.uploader_name}</p>
                </div>

                <ArrowRight className="h-4 w-4 text-muted-foreground transition-transform group-hover:translate-x-1 group-hover:text-primary" />
              </Link>

              <div className="relative mt-5 grid grid-cols-2 gap-2">
                <a
                  href={note.file_url}
                  target="_blank"
                  rel="noopener noreferrer"
                  onPointerMove={buttonLight}
                  className="pdf-btn inline-flex items-center justify-center gap-2 rounded-full bg-primary px-4 py-2.5 text-sm font-medium text-primary-foreground shadow-lg shadow-primary/25 transition-all hover:-translate-y-0.5 hover:shadow-xl hover:shadow-primary/35 active:translate-y-0 active:scale-95"
                >
                  <span className="relative z-10 inline-flex items-center gap-2">
                    <ExternalLink className="h-4 w-4" /> Full screen
                  </span>
                </a>

                <a
                  href={note.file_url}
                  download
                  className="inline-flex items-center justify-center gap-2 rounded-full border border-border bg-background px-4 py-2.5 text-sm font-medium transition-all hover:-translate-y-0.5 hover:bg-muted hover:shadow-md active:translate-y-0 active:scale-95"
                >
                  <Download className="h-4 w-4" /> Download
                </a>
              </div>

              {note.is_owner && (
                <div className="relative mt-3">
                  <DropdownMenu>
                    <DropdownMenuTrigger asChild>
                      <button
                        type="button"
                        className="flex w-full items-center justify-center gap-2 rounded-full border border-border bg-background px-4 py-2.5 text-sm font-medium transition-all hover:bg-muted active:scale-95"
                        aria-label="Note actions"
                      >
                        <MoreVertical className="h-4 w-4" />
                        Note actions
                      </button>
                    </DropdownMenuTrigger>

                    <DropdownMenuContent align="end" className="w-52">
                      <DropdownMenuItem onSelect={openUpdatePage}>
                        <Pencil className="h-4 w-4" />
                        Update note info
                      </DropdownMenuItem>
                      <DropdownMenuItem
                        className="text-destructive focus:text-destructive"
                        onSelect={() => {
                          setDeleteError("");
                          setDeleteDialogOpen(true);
                        }}
                      >
                        <Trash2 className="h-4 w-4" />
                        Delete this note
                      </DropdownMenuItem>
                    </DropdownMenuContent>
                  </DropdownMenu>

                  <AlertDialog
                    open={deleteDialogOpen}
                    onOpenChange={(open) => {
                      if (!deleteLoading) setDeleteDialogOpen(open);
                    }}
                  >
                    <AlertDialogContent>
                      <AlertDialogHeader>
                        <AlertDialogTitle>Delete this note?</AlertDialogTitle>
                        <AlertDialogDescription>
                          This permanently deletes the note and its ratings, comments, reviews, and
                          view history. The uploaded file will also be removed. This action cannot be
                          undone.
                        </AlertDialogDescription>
                      </AlertDialogHeader>

                      {deleteError && (
                        <p
                          role="alert"
                          className="rounded-xl border border-destructive/30 bg-destructive/5 p-2.5 text-xs text-destructive"
                        >
                          {deleteError}
                        </p>
                      )}

                      <AlertDialogFooter>
                        <AlertDialogCancel disabled={deleteLoading}>Cancel</AlertDialogCancel>
                        <AlertDialogAction
                          onClick={(event) => {
                            event.preventDefault();
                            handleDelete();
                          }}
                          disabled={deleteLoading}
                          className="bg-destructive text-destructive-foreground hover:bg-destructive/90"
                        >
                          {deleteLoading ? (
                            <LoaderCircle className="h-4 w-4 animate-spin" />
                          ) : (
                            <Trash2 className="h-4 w-4" />
                          )}
                          {deleteLoading ? "Deleting..." : "Delete note"}
                        </AlertDialogAction>
                      </AlertDialogFooter>
                    </AlertDialogContent>
                  </AlertDialog>
                </div>
              )}
            </div>

            {/* Ask AI panel */}
            {note.file_type !== "video" && aiOpen && (
              <div
                className="fixed inset-0 z-[70] flex justify-end bg-slate-950/30 backdrop-blur-[3px]"
                role="dialog"
                aria-modal="true"
                aria-label="Ask AI about this PDF"
              >
                <button
                  type="button"
                  className="absolute inset-0 cursor-default"
                  onClick={() => setAiOpen(false)}
                  aria-label="Close Ask AI"
                />

                <div className="relative flex h-full w-full max-w-[min(520px,92vw)] flex-col border-l border-border/70 bg-card shadow-[-24px_0_60px_-24px_rgba(15,23,42,.35)] animate-in slide-in-from-right duration-300">
                  <div className="relative overflow-hidden border-b border-border/70 px-6 py-5">
                    <div className="pointer-events-none absolute -right-12 -top-16 h-40 w-40 rounded-full bg-primary/20 blur-3xl" />
                    <div className="relative flex items-center justify-between">
                      <div className="flex items-center gap-3">
                        <span className="grid h-11 w-11 place-items-center rounded-2xl bg-gradient-to-br from-primary/25 to-primary/5 text-primary shadow-lg shadow-primary/20">
                          <Sparkles className="h-5 w-5" />
                        </span>
                        <div>
                          <p className="text-base font-semibold tracking-tight">Ask AI</p>
                          <p className="mt-0.5 text-xs text-muted-foreground">
                            Answers from this PDF
                          </p>
                        </div>
                      </div>
                      <div className="flex items-center gap-1">
                        {aiMessages.length > 0 && (
                          <button
                            type="button"
                            onClick={() => setAiMessages([])}
                            className="grid h-9 w-9 place-items-center rounded-full text-muted-foreground transition-all hover:bg-secondary hover:text-foreground active:scale-90"
                            aria-label="Clear AI chat"
                            title="Clear chat"
                          >
                            <RotateCcw className="h-4 w-4" />
                          </button>
                        )}
                        <button
                          type="button"
                          onClick={() => setAiOpen(false)}
                          className="grid h-9 w-9 place-items-center rounded-full text-muted-foreground transition-all hover:bg-secondary hover:text-foreground active:scale-90"
                          aria-label="Close Ask AI"
                        >
                          <X className="h-5 w-5" />
                        </button>
                      </div>
                    </div>
                  </div>

                  {aiMessages.length === 0 ? (
                    <div className="flex-1 overflow-y-auto px-6 py-8">
                      <div className="mx-auto max-w-sm text-center">
                        <span className="mx-auto grid h-14 w-14 place-items-center rounded-2xl bg-primary/10 text-primary shadow-lg shadow-primary/15">
                          <Bot className="h-7 w-7" />
                        </span>
                        <h2 className="mt-4 text-xl font-semibold tracking-tight">
                          What would you like to know?
                        </h2>
                        <p className="mt-2 text-sm leading-relaxed text-muted-foreground">
                          Ask a question about “{note.title}” and get a PDF-aware answer.
                        </p>
                      </div>
                      <div className="mt-7 grid gap-2.5">
                        {[
                          "Summarize this PDF",
                          "What are the key points?",
                          "Give me likely exam questions",
                        ].map((question) => (
                          <button
                            key={question}
                            type="button"
                            onClick={() => askSuggestedQuestion(question)}
                            className="group flex items-center justify-between rounded-2xl border border-border/70 bg-background px-4 py-3.5 text-left text-sm font-medium transition-all hover:-translate-y-0.5 hover:border-primary/30 hover:bg-primary/5 hover:shadow-lg hover:shadow-primary/10 active:scale-[0.98]"
                          >
                            <span>{question}</span>
                            <ArrowRight className="h-4 w-4 text-muted-foreground transition-transform group-hover:translate-x-1 group-hover:text-primary" />
                          </button>
                        ))}
                      </div>
                    </div>
                  ) : (
                    <div className="flex-1 space-y-5 overflow-y-auto px-6 py-6">
                      {aiMessages.map((message) => (
                        <div
                          key={message.id}
                          className={`animate-in fade-in slide-in-from-bottom-2 flex ${message.role === "user" ? "justify-end" : "justify-start"}`}
                        >
                          {message.role === "assistant" && (
                            <span className="mr-2.5 mt-1 grid h-8 w-8 shrink-0 place-items-center rounded-xl bg-primary/10 text-primary">
                              <Bot className="h-4 w-4" />
                            </span>
                          )}
                          <div
                            className={`max-w-[82%] rounded-2xl px-4 py-3 text-sm ${message.role === "user" ? "bg-primary text-primary-foreground shadow-lg shadow-primary/20" : "border border-border/60 bg-secondary/70 text-foreground"}`}
                          >
                            {message.role === "assistant" ? (
                              <MarkdownText text={message.text} />
                            ) : (
                              <p className="leading-6">{message.text}</p>
                            )}
                          </div>
                        </div>
                      ))}
                      {aiLoading && (
                        <div className="flex items-center gap-2 text-xs text-muted-foreground">
                          <span className="grid h-8 w-8 place-items-center rounded-xl bg-primary/10 text-primary">
                            <Bot className="h-4 w-4" />
                          </span>
                          <span className="flex gap-1 rounded-full border border-border/60 bg-secondary/70 px-3 py-2">
                            <span className="h-1.5 w-1.5 animate-bounce rounded-full bg-primary" />
                            <span className="h-1.5 w-1.5 animate-bounce rounded-full bg-primary [animation-delay:150ms]" />
                            <span className="h-1.5 w-1.5 animate-bounce rounded-full bg-primary [animation-delay:300ms]" />
                          </span>
                        </div>
                      )}
                    </div>
                  )}

                  <div className="border-t border-border/70 bg-card/95 px-5 py-4 backdrop-blur">
                    <form id="ask-ai-form" onSubmit={handleAiSubmit}>
                      <div className="flex items-end gap-2.5 rounded-2xl border border-border bg-background p-2 shadow-sm transition-all focus-within:border-primary/40 focus-within:ring-4 focus-within:ring-primary/10">
                        <textarea
                          value={aiQuestion}
                          onChange={(event) => setAiQuestion(event.target.value)}
                          onKeyDown={(event) => {
                            if (event.key === "Enter" && !event.shiftKey) {
                              event.preventDefault();
                              event.currentTarget.form?.requestSubmit();
                            }
                          }}
                          rows={2}
                          maxLength={500}
                          placeholder="Ask about this PDF..."
                          disabled={aiLoading}
                          className="min-h-12 flex-1 resize-none border-0 bg-transparent px-2 py-2 text-sm outline-none placeholder:text-muted-foreground/70 disabled:opacity-60"
                        />
                        <button
                          type="submit"
                          disabled={!aiQuestion.trim() || aiLoading}
                          className="mb-0.5 grid h-11 w-11 shrink-0 place-items-center rounded-xl bg-primary text-primary-foreground shadow-lg shadow-primary/25 transition-all hover:-translate-y-0.5 active:scale-90 disabled:cursor-not-allowed disabled:opacity-50"
                          aria-label="Send question"
                        >
                          {aiLoading ? (
                            <LoaderCircle className="h-5 w-5 animate-spin" />
                          ) : (
                            <Send className="h-5 w-5" />
                          )}
                        </button>
                      </div>
                      <p className="mt-2 text-center text-[10px] text-muted-foreground">
                        Enter to send · Shift + Enter for a new line
                      </p>
                    </form>
                  </div>
                </div>
              </div>
            )}

            {/* Rate this PDF */}
            {note.review_status === "approved" && (
              <div
                className="pdf-card pdf-rise rounded-3xl border border-border/60 bg-card p-6"
                style={{ animationDelay: "220ms" }}
                onPointerMove={spot}
                onPointerLeave={unspot}
              >
                <div className="relative flex items-center justify-between">
                  <p className="text-[11px] font-semibold uppercase tracking-[0.14em] text-muted-foreground">
                    {note.is_owner
                      ? "Your upload"
                      : myRating
                        ? "Your rating"
                        : isVideo
                          ? "Rate this video"
                          : "Rate this PDF"}
                  </p>

                  {ratingLoading && (
                    <LoaderCircle className="h-4 w-4 animate-spin text-muted-foreground" />
                  )}
                </div>

                {note.is_owner ? (
                  <p className="relative mt-2 text-sm text-muted-foreground">
                    You can't rate your own upload.
                  </p>
                ) : (
                  <>
                    <div
                      className="relative mt-3 flex items-center gap-1"
                      onMouseLeave={() => setHoverRating(0)}
                    >
                      {[1, 2, 3, 4, 5].map((star) => (
                        <button
                          key={star}
                          type="button"
                          disabled={!canRate || ratingLoading}
                          onMouseEnter={() => canRate && setHoverRating(star)}
                          onClick={() => handleRate(star)}
                          aria-label={`Rate ${star} star${star === 1 ? "" : "s"}`}
                          className="rounded-lg p-1 transition-transform duration-150 hover:scale-125 active:scale-95 disabled:cursor-default disabled:hover:scale-100"
                        >
                          <Star
                            className={`h-7 w-7 transition-colors ${
                              activeStars >= star
                                ? "pdf-star-on fill-highlight text-highlight drop-shadow-[0_0_8px_hsl(var(--highlight)/.6)]"
                                : "text-border"
                            }`}
                          />
                        </button>
                      ))}

                      <span className="ml-2 text-sm font-medium text-muted-foreground">
                        {starLabels[activeStars] ?? ""}
                      </span>
                    </div>

                    {myRating > 0 && (
                      <p className="relative mt-2 text-xs text-muted-foreground">
                        You rated this {myRating} star
                        {myRating === 1 ? "" : "s"}. Tap a star to change it.
                      </p>
                    )}
                  </>
                )}

                {ratingError && (
                  <p
                    className="relative mt-3 rounded-xl border border-destructive/30 bg-destructive/5 p-2.5 text-xs text-destructive"
                    role="alert"
                  >
                    {ratingError}
                  </p>
                )}
              </div>
            )}

            {/* Report this PDF */}
            {!reportSent ? (
              reportFormOpen ? (
                <form
                  className="animate-in fade-in slide-in-from-top-1 space-y-4 rounded-3xl border border-destructive/20 bg-card p-6 shadow-xl shadow-destructive/5"
                  onSubmit={handleReportSubmit}
                >
                  <div className="flex items-center gap-2 text-sm font-semibold">
                    <Flag className="h-4 w-4 text-destructive" /> Report a problem
                  </div>

                  <div>
                    <p className="mb-2 text-[11px] font-semibold uppercase tracking-[0.14em] text-muted-foreground">
                      Reason
                    </p>

                    <div className="flex flex-wrap gap-1.5" role="radiogroup" aria-label="Reason">
                      {REASONS.map((reason) => (
                        <button
                          key={reason}
                          type="button"
                          role="radio"
                          aria-checked={reportReason === reason}
                          disabled={reportLoading}
                          onClick={() => setReportReason(reason)}
                          className={`rounded-full border px-3 py-1 text-xs font-medium transition-all active:scale-95 ${
                            reportReason === reason
                              ? "border-destructive bg-destructive text-destructive-foreground"
                              : "border-border bg-background hover:border-destructive/40"
                          }`}
                        >
                          {reason}
                        </button>
                      ))}
                    </div>
                  </div>

                  <div>
                    <label
                      htmlFor="report-detail"
                      className="mb-2 block text-[11px] font-semibold uppercase tracking-[0.14em] text-muted-foreground"
                    >
                      Details (optional)
                    </label>

                    <textarea
                      id="report-detail"
                      className="w-full resize-none rounded-2xl border border-border bg-background px-4 py-3 text-sm outline-none transition-all focus:border-primary/50 focus:ring-4 focus:ring-primary/10"
                      rows={3}
                      value={reportDetail}
                      onChange={(event) => setReportDetail(event.target.value)}
                      placeholder="Help admins understand the problem"
                      maxLength={1000}
                      disabled={reportLoading}
                    />

                    <p className="mt-1 text-right text-[10px] tabular-nums text-muted-foreground">
                      {reportDetail.length}/1000
                    </p>
                  </div>

                  {reportError && (
                    <p
                      className="rounded-xl border border-destructive/30 bg-destructive/5 p-2.5 text-xs text-destructive"
                      role="alert"
                    >
                      {reportError}
                    </p>
                  )}

                  <div className="flex gap-2">
                    <button
                      type="submit"
                      disabled={reportLoading}
                      className="inline-flex flex-1 items-center justify-center gap-2 rounded-full bg-destructive px-4 py-2.5 text-sm font-medium text-destructive-foreground transition-all hover:-translate-y-0.5 active:scale-95 disabled:opacity-50"
                    >
                      {reportLoading ? (
                        <>
                          <LoaderCircle className="h-4 w-4 animate-spin" />
                          Sending
                        </>
                      ) : (
                        "Send report"
                      )}
                    </button>

                    <button
                      type="button"
                      onClick={() => setReportFormOpen(false)}
                      disabled={reportLoading}
                      className="rounded-full border border-border px-4 py-2.5 text-sm font-medium transition-all hover:bg-muted active:scale-95"
                    >
                      Cancel
                    </button>
                  </div>
                </form>
              ) : (
                <button
                  type="button"
                  onClick={() => setReportFormOpen(true)}
                  className="flex w-full items-center justify-center gap-2 rounded-full py-2 text-xs font-medium text-muted-foreground transition-colors hover:text-destructive"
                >
                  <Flag className="h-3.5 w-3.5" /> Report this {isVideo ? "video" : "PDF"}
                </button>
              )
            ) : (
              <div className="animate-in fade-in zoom-in-95 flex items-center gap-3 rounded-3xl border border-success/30 bg-success/5 p-4 text-sm">
                <CheckCircle2 className="h-5 w-5 shrink-0 text-success" />
                <span>Thanks — your report was sent to the admins.</span>
              </div>
            )}
          </aside>

          {/* Comments (left column, second row) */}
          {note.review_status === "approved" && (
            <div className="min-w-0 lg:col-start-1 lg:row-start-2">
              <CommentsSection noteId={note.id} />
            </div>
          )}
        </div>
      </div>
    </div>
  );
}