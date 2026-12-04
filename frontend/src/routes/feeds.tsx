import { createFileRoute, Link } from "@tanstack/react-router";
import {
  useCallback,
  useEffect,
  useMemo,
  useRef,
  useState,
  type Dispatch,
  type SetStateAction,
} from "react";
import axios from "axios";

import { NoteCard, type Note } from "@/components/PdfCard";
import api from "@/lib/api";

import {
  ArrowDownWideNarrow,
  ArrowUpWideNarrow,
  Check,
  FileText,
  Layers,
  LoaderCircle,
  Lock,
  SlidersHorizontal,
  Sparkles,
  Star,
  X,
  Video,
  Users,
  Compass,
} from "lucide-react";

export const Route = createFileRoute("/feeds")({
  head: () => ({
    meta: [
      { title: "Your feed — Suggestion Hub" },
      {
        name: "description",
        content: "Approved notes and suggestions for your courses.",
      },
    ],
  }),
  component: Feed,
});

type AuthStatus = "checking" | "authenticated" | "unauthenticated";
type SortOrder = "newest" | "oldest";
type FileType = "pdf" | "video";
type FeedMode = "normal" | "following";

type CurrentUser = {
  id: number;
  full_name: string;
  email: string;
  role: string;
  department_id?: number;
  student_id?: string;
  intake?: string;
  section?: string;
};

type FeedNote = Note & {
  course_code: string;
  course_name: string;
  intake: string;
  section: string;
  type: string;
  rating_avg: string | number;
  rating_count: number;
  created_at: string;
  uploader_name: string;
  file_url: string;
  file_type?: FileType;
};

type CourseOption = { code: string; name: string };

type FilterOptions = {
  courses: CourseOption[];
  types: string[];
  intakes: string[];
  sections: string[];
  file_types: FileType[];
};

type NotesResponse = {
  status: string;
  message?: string;
  notes: FeedNote[];
  total: number;
  course_count: number;
  filter_options: FilterOptions;
  limit: number;
  offset: number;
  next_offset: number | null;
  has_more: boolean;
};

const emptyFilterOptions: FilterOptions = {
  courses: [],
  types: [],
  intakes: [],
  sections: [],
  file_types: [],
};

function mergeNotes(current: FeedNote[], incoming: FeedNote[]) {
  const byId = new Map(current.map((note) => [note.id, note]));
  incoming.forEach((note) => byId.set(note.id, note));
  return Array.from(byId.values());
}

function Feed() {
  const [authStatus, setAuthStatus] = useState<AuthStatus>("checking");
  const [currentUser, setCurrentUser] = useState<CurrentUser | null>(null);

  const [error, setError] = useState("");
  const [notes, setNotes] = useState<FeedNote[]>([]);
  const [notesLoading, setNotesLoading] = useState(false);
  const [loadingMore, setLoadingMore] = useState(false);
  const [total, setTotal] = useState(0);
  const [courseCount, setCourseCount] = useState(0);
  const [filterOptions, setFilterOptions] = useState<FilterOptions>(emptyFilterOptions);
  const [hasMore, setHasMore] = useState(false);
  const [nextOffset, setNextOffset] = useState<number | null>(0);

  const requestRef = useRef<AbortController | null>(null);
  const loadingMoreRef = useRef(false);
  const sentinelRef = useRef<HTMLDivElement | null>(null);

  // Feed mode
  const [feedMode, setFeedMode] = useState<FeedMode>("normal");

  // Filter state
  const [selectedCourses, setSelectedCourses] = useState<string[]>([]);
  const [selectedTypes, setSelectedTypes] = useState<string[]>([]);
  const [selectedIntakes, setSelectedIntakes] = useState<string[]>([]);
  const [selectedSections, setSelectedSections] = useState<string[]>([]);
  const [selectedFileTypes, setSelectedFileTypes] = useState<FileType[]>([]);
  const [minimumRating, setMinimumRating] = useState<number | null>(null);
  const [sortOrder, setSortOrder] = useState<SortOrder>("newest");

  const [showFilters, setShowFilters] = useState(false);

  // Check Django session
  useEffect(() => {
    let active = true;

    async function checkLogin() {
      try {
        const response = await api.get("/accounts/me/", {
          headers: {
            Accept: "application/json",
          },
        });

        if (!active) return;

        const loggedIn = Boolean(response.data.loggedIn ?? response.data.logedIn);

        if (loggedIn && response.data.user) {
          setCurrentUser(response.data.user);
          setAuthStatus("authenticated");
        } else {
          setCurrentUser(null);
          setAuthStatus("unauthenticated");
        }
      } catch (err) {
        console.error("Login check failed:", err);

        if (active) {
          setCurrentUser(null);
          setAuthStatus("unauthenticated");
        }
      }
    }

    void checkLogin();

    return () => {
      active = false;
    };
  }, []);

  const buildParams = useCallback(
    (offset: number) => ({
      limit: 5,
      offset,
      courses: selectedCourses.join(","),
      types: selectedTypes.join(","),
      intakes: selectedIntakes.join(","),
      sections: selectedSections.join(","),
      file_types: selectedFileTypes.join(","),
      min_rating: minimumRating ?? "",
      sort: sortOrder,
    }),
    [
      minimumRating,
      selectedCourses,
      selectedFileTypes,
      selectedIntakes,
      selectedSections,
      selectedTypes,
      sortOrder,
    ],
  );

  const fetchPage = useCallback(
    async (offset: number, reset: boolean) => {
      requestRef.current?.abort();
      const controller = new AbortController();
      requestRef.current = controller;

      if (reset) {
        setNotesLoading(true);
        setLoadingMore(false);
        loadingMoreRef.current = false;
        setNotes([]);
        setTotal(0);
        setCourseCount(0);
        setFilterOptions(emptyFilterOptions);
        setHasMore(false);
        setNextOffset(0);
      } else {
        setLoadingMore(true);
        loadingMoreRef.current = true;
      }
      setError("");

      try {
        const endpoint =
          feedMode === "following" ? "/feeds/get_feeds_by_following/" : "/feeds/get_feeds/";

        const response = await api.get<NotesResponse>(endpoint, {
          headers: {
            Accept: "application/json",
          },
          params: buildParams(offset),
          signal: controller.signal,
        });

        if (controller.signal.aborted) return;

        if (response.data.status === "success") {
          setNotes((current) =>
            reset ? response.data.notes : mergeNotes(current, response.data.notes),
          );
          setTotal(response.data.total);
          setCourseCount(response.data.course_count);
          setFilterOptions(response.data.filter_options ?? emptyFilterOptions);
          setHasMore(response.data.has_more);
          setNextOffset(response.data.next_offset ?? offset + response.data.notes.length);
        } else {
          if (reset) setNotes([]);
          setError(response.data.message ?? "Could not load the selected feed.");
        }
      } catch (err) {
        if (controller.signal.aborted || axios.isCancel(err)) return;

        if (reset) setNotes([]);
        setError(
          axios.isAxiosError(err)
            ? (err.response?.data?.error ??
                err.response?.data?.detail ??
                "Could not load notes. Please check the feed API endpoint.")
            : "An unexpected error occurred while loading notes.",
        );
      } finally {
        if (!controller.signal.aborted) {
          setNotesLoading(false);
          setLoadingMore(false);
          loadingMoreRef.current = false;
        }
      }
    },
    [buildParams, feedMode],
  );

  useEffect(() => {
    if (authStatus !== "authenticated") return;

    void fetchPage(0, true);

    return () => {
      requestRef.current?.abort();
    };
  }, [authStatus, fetchPage]);

  const loadMore = useCallback(() => {
    if (!hasMore || notesLoading || loadingMoreRef.current || nextOffset === null) {
      return;
    }

    void fetchPage(nextOffset, false);
  }, [fetchPage, hasMore, nextOffset, notesLoading]);

  useEffect(() => {
    const sentinel = sentinelRef.current;
    if (!sentinel || !hasMore || notesLoading || loadingMore) return;

    const observer = new IntersectionObserver(
      (entries) => {
        if (entries.some((entry) => entry.isIntersecting)) loadMore();
      },
      { rootMargin: "240px" },
    );

    observer.observe(sentinel);
    return () => observer.disconnect();
  }, [hasMore, loadMore, loadingMore, notes.length, notesLoading]);

  const courses = filterOptions.courses;
  const types = filterOptions.types;
  const intakes = filterOptions.intakes;
  const courseNameByCode = useMemo(
    () => new Map(courses.map((course) => [course.code, course.name])),
    [courses],
  );
  const sections = useMemo(
    () => [...filterOptions.sections].sort((a, b) => Number(a) - Number(b)),
    [filterOptions.sections],
  );
  const fileTypes: FileType[] = filterOptions.file_types.length
    ? filterOptions.file_types
    : ["pdf", "video"];

  const toggleFilter = (
    value: string,
    selected: string[],
    setSelected: Dispatch<SetStateAction<string[]>>,
  ) => {
    setSelected((previous) =>
      previous.includes(value) ? previous.filter((item) => item !== value) : [...previous, value],
    );
  };

  const clearFilters = () => {
    setSelectedCourses([]);
    setSelectedTypes([]);
    setSelectedIntakes([]);
    setSelectedSections([]);
    setSelectedFileTypes([]);
    setMinimumRating(null);
    setSortOrder("newest");
  };

  const activeFilterCount =
    selectedCourses.length +
    selectedTypes.length +
    selectedIntakes.length +
    selectedSections.length +
    selectedFileTypes.length +
    (minimumRating !== null ? 1 : 0);

  const greeting = (() => {
    const h = new Date().getHours();
    if (h < 12) return "Good morning";
    if (h < 18) return "Good afternoon";
    return "Good evening";
  })();

  // Active filter chips
  const activeChips: { label: string; remove: () => void }[] = [
    ...selectedCourses.map((v) => ({
      label: courseNameByCode.get(v) ?? v,
      remove: () => toggleFilter(v, selectedCourses, setSelectedCourses),
    })),

    ...selectedTypes.map((v) => ({
      label: v,
      remove: () => toggleFilter(v, selectedTypes, setSelectedTypes),
    })),

    ...selectedIntakes.map((v) => ({
      label: `Intake ${v}`,
      remove: () => toggleFilter(v, selectedIntakes, setSelectedIntakes),
    })),

    ...selectedSections.map((v) => ({
      label: `Section ${v}`,
      remove: () => toggleFilter(v, selectedSections, setSelectedSections),
    })),

    ...selectedFileTypes.map((v) => ({
      label: v.toUpperCase(),
      remove: () => setSelectedFileTypes((previous) => previous.filter((item) => item !== v)),
    })),

    ...(minimumRating !== null
      ? [
          {
            label: `${minimumRating}★ & above`,
            remove: () => setMinimumRating(null),
          },
        ]
      : []),
  ];

  type FilterOption = { value: string; label: string };

  // Reusable filter group
  const FilterGroup = ({
    title,
    options,
    selected,
    setSelected,
  }: {
    title: string;
    options: FilterOption[];
    selected: string[];
    setSelected: Dispatch<SetStateAction<string[]>>;
  }) => (
    <section className="border-t border-border/60 pt-5">
      <div className="mb-3 flex items-center justify-between">
        <h3 className="text-[11px] font-semibold uppercase tracking-[0.14em] text-muted-foreground">
          {title}
        </h3>

        {selected.length > 0 && (
          <span className="rounded-full bg-primary/10 px-2 py-0.5 text-[10px] font-semibold text-primary">
            {selected.length}
          </span>
        )}
      </div>

      {options.length === 0 ? (
        <p className="text-xs italic text-muted-foreground/70">No options yet</p>
      ) : (
        <div className="flex max-h-40 flex-wrap gap-1.5 overflow-y-auto pr-1">
          {options.map((option) => {
            const active = selected.includes(option.value);

            return (
              <button
                key={option.value}
                type="button"
                aria-pressed={active}
                onClick={() => toggleFilter(option.value, selected, setSelected)}
                className={`inline-flex items-center gap-1 rounded-full border px-3 py-1 text-xs font-medium transition-all duration-200 ${
                  active
                    ? "border-primary bg-primary text-primary-foreground shadow-sm"
                    : "border-border bg-background/60 text-foreground/80 hover:border-primary/40 hover:text-foreground"
                }`}
              >
                {active && <Check className="h-3 w-3" />}
                {option.label}
              </button>
            );
          })}
        </div>
      )}
    </section>
  );

  if (authStatus === "checking") {
    return (
      <div className="flex min-h-[60vh] flex-col items-center justify-center gap-4 px-4">
        <div className="h-10 w-10 animate-spin rounded-full border-2 border-primary/20 border-t-primary" />
        <p className="text-xs uppercase tracking-[0.2em] text-muted-foreground">
          Verifying session
        </p>
      </div>
    );
  }

  if (authStatus === "unauthenticated") {
    return (
      <div className="flex min-h-[70vh] items-center justify-center px-4">
        <div className="relative w-full max-w-md overflow-hidden rounded-3xl border border-border/60 bg-card p-10 text-center shadow-2xl shadow-primary/5">
          <div className="pointer-events-none absolute -top-24 left-1/2 h-48 w-48 -translate-x-1/2 rounded-full bg-primary/15 blur-3xl" />

          <div className="relative mx-auto mb-6 flex h-14 w-14 items-center justify-center rounded-2xl border border-primary/20 bg-primary/10 text-primary">
            <Lock className="h-6 w-6" />
          </div>

          <h1 className="relative text-3xl font-semibold tracking-tight">Members only</h1>

          <p className="relative mt-3 text-sm leading-relaxed text-muted-foreground">
            Sign in to unlock curated notes and suggestions from your university community.
          </p>

          <Link
            to="/login"
            className="btn-primary relative mt-8 block w-full rounded-xl py-3 text-center font-medium shadow-lg shadow-primary/20 transition-transform hover:-translate-y-0.5"
          >
            Continue to login
          </Link>
        </div>
      </div>
    );
  }

  if (!currentUser) return null;

  const firstName = currentUser.full_name.split(" ")[0];

  return (
    <div className="mx-auto max-w-7xl px-4 py-10 sm:px-6 lg:py-14">
      {/* Hero header */}
      <header className="relative mb-8 overflow-hidden rounded-3xl border border-border/60 bg-card px-6 py-8 sm:px-10 sm:py-10">
        <div className="pointer-events-none absolute -right-20 -top-20 h-64 w-64 rounded-full bg-primary/10 blur-3xl" />

        <div className="relative flex flex-wrap items-end justify-between gap-6">
          <div>
            <span className="inline-flex items-center gap-1.5 rounded-full border border-primary/20 bg-primary/5 px-3 py-1 text-[11px] font-semibold uppercase tracking-[0.16em] text-primary">
              <Sparkles className="h-3 w-3" /> Your feed
            </span>

            <h1 className="mt-4 text-4xl font-semibold tracking-tight sm:text-5xl">
              {greeting}, <span className="text-primary">{firstName}</span>
            </h1>

            <p className="mt-3 max-w-lg text-sm leading-relaxed text-muted-foreground sm:text-base">
              Hand-picked notes and suggestions, shared by your university community.
            </p>
          </div>

          <dl className="flex gap-8">
            <div>
              <dt className="text-[11px] uppercase tracking-[0.14em] text-muted-foreground">
                Notes
              </dt>
              <dd className="mt-1 text-3xl font-semibold tabular-nums">{total}</dd>
            </div>

            <div>
              <dt className="text-[11px] uppercase tracking-[0.14em] text-muted-foreground">
                Courses
              </dt>
              <dd className="mt-1 text-3xl font-semibold tabular-nums">{courseCount}</dd>
            </div>
          </dl>
        </div>
      </header>

      {/* Feed mode selector - upper left */}
      <div className="mb-7 flex flex-wrap items-center justify-between gap-4">
        <div>
          <p className="mb-2 text-xs font-semibold uppercase tracking-[0.14em] text-muted-foreground">
            Explore feeds
          </p>

          <div className="inline-flex flex-wrap items-center gap-1 rounded-2xl border border-border/70 bg-card p-1.5 shadow-sm">
            <button
              type="button"
              onClick={() => setFeedMode("normal")}
              disabled={notesLoading}
              aria-pressed={feedMode === "normal"}
              className={`inline-flex items-center gap-2 rounded-xl px-4 py-2.5 text-sm font-semibold transition-all ${
                feedMode === "normal"
                  ? "bg-primary text-primary-foreground shadow-md"
                  : "text-muted-foreground hover:bg-muted hover:text-foreground"
              } disabled:cursor-wait disabled:opacity-70`}
            >
              <Compass className="h-4 w-4" />
              For You
            </button>

            <button
              type="button"
              onClick={() => setFeedMode("following")}
              disabled={notesLoading}
              aria-pressed={feedMode === "following"}
              className={`inline-flex items-center gap-2 rounded-xl px-4 py-2.5 text-sm font-semibold transition-all ${
                feedMode === "following"
                  ? "bg-primary text-primary-foreground shadow-md"
                  : "text-muted-foreground hover:bg-muted hover:text-foreground"
              } disabled:cursor-wait disabled:opacity-70`}
            >
              <Users className="h-4 w-4" />
              Following
            </button>
          </div>
        </div>

        <p className="text-xs text-muted-foreground">
          {feedMode === "following"
            ? "Notes shared by people you follow"
            : "Discover notes from your university community"}
        </p>
      </div>

      <div className="grid grid-cols-1 items-start gap-8 lg:grid-cols-[minmax(0,1fr)_300px]">
        {/* Main feed */}
        <main className="min-w-0">
          {error && (
            <div
              className="mb-6 rounded-2xl border border-destructive/30 bg-destructive/5 p-4 text-sm text-destructive"
              role="alert"
            >
              {error}
            </div>
          )}

          {/* Toolbar */}
          <div className="mb-5 flex flex-wrap items-center justify-between gap-3">
            <div>
              <h2 className="text-xl font-semibold tracking-tight">
                {feedMode === "following" ? "Following feed" : "Discover notes"}
              </h2>
              <p className="mt-1 text-xs text-muted-foreground">
                Showing <span className="font-semibold text-foreground">{notes.length}</span> of{" "}
                <span className="font-semibold text-foreground">{total}</span> notes
              </p>
            </div>

            <button
              type="button"
              onClick={() => setShowFilters((previous) => !previous)}
              aria-expanded={showFilters}
              aria-controls="feed-filter-panel"
              className="inline-flex items-center gap-2 rounded-full border border-border px-4 py-2 text-sm font-medium transition-colors hover:bg-muted lg:hidden"
            >
              <SlidersHorizontal className="h-4 w-4" />
              Filters
              {activeFilterCount > 0 && (
                <span className="rounded-full bg-primary px-1.5 text-[10px] font-semibold text-primary-foreground">
                  {activeFilterCount}
                </span>
              )}
            </button>
          </div>

          {/* Active filter chips */}
          {activeChips.length > 0 && (
            <div className="mb-5 flex flex-wrap items-center gap-2">
              {activeChips.map((chip) => (
                <button
                  key={chip.label}
                  type="button"
                  onClick={chip.remove}
                  className="group inline-flex items-center gap-1.5 rounded-full bg-primary/10 px-3 py-1 text-xs font-medium text-primary transition-colors hover:bg-primary/15"
                >
                  {chip.label}
                  <X className="h-3 w-3 opacity-60 group-hover:opacity-100" />
                </button>
              ))}

              <button
                type="button"
                onClick={clearFilters}
                className="text-xs font-medium text-muted-foreground underline-offset-4 hover:text-foreground hover:underline"
              >
                Clear all
              </button>
            </div>
          )}

          {/* Notes list */}
          <div className="space-y-4">
            {notesLoading ? (
              Array.from({ length: 3 }).map((_, i) => (
                <div
                  key={i}
                  className="animate-pulse rounded-2xl border border-border/60 bg-card p-6"
                >
                  <div className="h-4 w-1/3 rounded bg-muted" />
                  <div className="mt-4 h-3 w-2/3 rounded bg-muted" />
                  <div className="mt-2 h-3 w-1/2 rounded bg-muted" />
                </div>
              ))
            ) : (
              <>
                {notes.map((note, i) => (
                  <div
                    key={note.id}
                    className="animate-in fade-in slide-in-from-bottom-2 fill-mode-both transition-transform duration-300 hover:-translate-y-0.5"
                    style={{ animationDelay: `${(i % 4) * 60}ms` }}
                  >
                    <NoteCard note={note} />
                  </div>
                ))}

                {!notes.length && !notesLoading && !error && (
                  <div className="flex flex-col items-center rounded-3xl border border-dashed border-border py-16 text-center">
                    <div className="mb-4 flex h-12 w-12 items-center justify-center rounded-2xl bg-muted text-muted-foreground">
                      {feedMode === "following" ? (
                        <Users className="h-5 w-5" />
                      ) : (
                        <FileText className="h-5 w-5" />
                      )}
                    </div>

                    <p className="font-medium">
                      {feedMode === "following"
                        ? "No notes from followed users yet"
                        : "Nothing here yet"}
                    </p>

                    <p className="mt-1 max-w-sm text-sm text-muted-foreground">
                      {feedMode === "following"
                        ? "Follow other users to see their shared notes here."
                        : "Try loosening your filters to discover more notes."}
                    </p>

                    {feedMode === "following" && (
                      <Link
                        to="/search"
                        className="mt-5 rounded-full border border-border px-4 py-2 text-sm font-medium hover:bg-muted"
                      >
                        Find people to follow
                      </Link>
                    )}

                    {activeFilterCount > 0 && (
                      <button
                        type="button"
                        onClick={clearFilters}
                        className="mt-5 rounded-full border border-border px-4 py-2 text-sm font-medium hover:bg-muted"
                      >
                        Reset filters
                      </button>
                    )}
                  </div>
                )}
              </>
            )}
          </div>

          {loadingMore && (
            <div className="mt-6 flex justify-center text-xs text-muted-foreground">
              <LoaderCircle className="mr-2 size-4 animate-spin" />
              Loading more notes…
            </div>
          )}

          {hasMore && <div ref={sentinelRef} aria-hidden="true" className="h-px" />}

          {hasMore && !notesLoading && (
            <div className="mt-8 flex justify-center">
              <button
                type="button"
                onClick={loadMore}
                disabled={loadingMore}
                className="inline-flex items-center gap-2 rounded-full border border-border bg-card px-6 py-2.5 text-sm font-medium shadow-sm transition-all hover:-translate-y-0.5 hover:shadow-md disabled:cursor-wait disabled:opacity-70"
              >
                {loadingMore ? (
                  <LoaderCircle className="size-4 animate-spin" />
                ) : (
                  <Layers className="h-4 w-4" />
                )}
                {loadingMore
                  ? "Loading more…"
                  : `Load more · ${Math.max(total - notes.length, 0)} left`}
              </button>
            </div>
          )}
        </main>

        {/* Right-side filters */}
        {showFilters && (
          <button
            type="button"
            aria-label="Close filters"
            onClick={() => setShowFilters(false)}
            className="fixed inset-0 z-[55] bg-black/60 lg:hidden"
          />
        )}
        <aside
          id="feed-filter-panel"
          className={`${
            showFilters
              ? "fixed inset-y-0 right-0 z-[60] block h-full w-[85%] max-w-sm overflow-y-auto"
              : "hidden"
          } space-y-5 rounded-l-3xl border border-border/60 bg-card p-6 shadow-xl shadow-primary/5 backdrop-blur lg:sticky lg:top-24 lg:z-auto lg:block lg:max-h-[calc(100vh-7rem)] lg:w-auto lg:max-w-none lg:overflow-y-auto lg:rounded-3xl lg:bg-card/80`}
        >
          <div className="flex items-center justify-between">
            <h2 className="flex items-center gap-2 text-base font-semibold tracking-tight">
              <SlidersHorizontal className="h-4 w-4 text-primary" />
              Refine
            </h2>

            <div className="flex items-center gap-3">
              {activeFilterCount > 0 && (
                <button
                  type="button"
                  onClick={clearFilters}
                  className="text-xs font-medium text-primary hover:underline"
                >
                  Reset
                </button>
              )}
              <button
                type="button"
                onClick={() => setShowFilters(false)}
                className="grid size-8 place-items-center rounded-full border border-border text-muted-foreground hover:bg-muted lg:hidden"
                aria-label="Close filters"
              >
                <X className="h-4 w-4" />
              </button>
            </div>
          </div>

          {/* Sort by upload date */}
          <section>
            <h3 className="mb-3 text-[11px] font-semibold uppercase tracking-[0.14em] text-muted-foreground">
              Upload date
            </h3>

            <div className="grid grid-cols-2 gap-1 rounded-xl bg-muted p-1">
              {(
                [
                  {
                    value: "newest",
                    label: "Newest",
                    Icon: ArrowDownWideNarrow,
                  },
                  {
                    value: "oldest",
                    label: "Oldest",
                    Icon: ArrowUpWideNarrow,
                  },
                ] as const
              ).map(({ value, label, Icon }) => (
                <button
                  key={value}
                  type="button"
                  aria-pressed={sortOrder === value}
                  onClick={() => setSortOrder(value)}
                  className={`inline-flex items-center justify-center gap-1.5 rounded-lg py-2 text-xs font-medium transition-all ${
                    sortOrder === value
                      ? "bg-background text-foreground shadow-sm"
                      : "text-muted-foreground hover:text-foreground"
                  }`}
                >
                  <Icon className="h-3.5 w-3.5" />
                  {label}
                </button>
              ))}
            </div>
          </section>

          {/* File type filter */}
          <section className="border-t border-border/60 pt-5">
            <div className="mb-3 flex items-center justify-between">
              <h3 className="text-[11px] font-semibold uppercase tracking-[0.14em] text-muted-foreground">
                File type
              </h3>

              {selectedFileTypes.length > 0 && (
                <button
                  type="button"
                  onClick={() => setSelectedFileTypes([])}
                  className="text-xs font-medium text-primary hover:underline"
                >
                  Clear
                </button>
              )}
            </div>

            <div className="grid grid-cols-2 gap-2">
              {fileTypes.map((fileType) => {
                const active = selectedFileTypes.includes(fileType);
                const Icon = fileType === "pdf" ? FileText : Video;

                return (
                  <button
                    key={fileType}
                    type="button"
                    aria-pressed={active}
                    onClick={() =>
                      setSelectedFileTypes((previous) =>
                        previous.includes(fileType)
                          ? previous.filter((item) => item !== fileType)
                          : [...previous, fileType],
                      )
                    }
                    className={`flex items-center justify-center gap-2 rounded-xl border px-3 py-2.5 text-sm font-medium transition-all ${
                      active
                        ? "border-primary bg-primary text-primary-foreground shadow-sm"
                        : "border-border bg-background/60 text-foreground/80 hover:border-primary/40"
                    }`}
                  >
                    <Icon className="h-4 w-4" />
                    {fileType.toUpperCase()}
                    {active && <Check className="h-3.5 w-3.5" />}
                  </button>
                );
              })}
            </div>

            <p className="mt-2 text-xs text-muted-foreground">Select PDF, video, or both.</p>
          </section>

          {/* Minimum rating filter */}
          <section className="border-t border-border/60 pt-5">
            <div className="mb-3 flex items-center justify-between">
              <h3 className="text-[11px] font-semibold uppercase tracking-[0.14em] text-muted-foreground">
                Minimum rating
              </h3>

              {minimumRating !== null && (
                <button
                  type="button"
                  onClick={() => setMinimumRating(null)}
                  className="text-xs font-medium text-primary hover:underline"
                >
                  Clear
                </button>
              )}
            </div>

            <div className="flex flex-wrap gap-2">
              {[4, 3, 2, 1].map((rating) => {
                const active = minimumRating === rating;

                return (
                  <button
                    key={rating}
                    type="button"
                    aria-pressed={active}
                    onClick={() => setMinimumRating(active ? null : rating)}
                    className={`inline-flex items-center gap-1.5 rounded-full border px-3 py-1.5 text-xs font-medium transition-all ${
                      active
                        ? "border-primary bg-primary text-primary-foreground shadow-sm"
                        : "border-border bg-background/60 text-foreground/80 hover:border-primary/40"
                    }`}
                  >
                    <Star className={`h-3 w-3 ${active ? "fill-current" : ""}`} />
                    {rating}+
                  </button>
                );
              })}
            </div>

            <p className="mt-2 text-xs text-muted-foreground">
              Show notes with this average rating or higher.
            </p>
          </section>

          {/* Course filter */}
          <FilterGroup
            title="Course"
            options={courses.map((course) => ({ value: course.code, label: course.name || course.code }))}
            selected={selectedCourses}
            setSelected={setSelectedCourses}
          />

          {/* Note type filter */}
          <FilterGroup
            title="Type"
            options={types.map((value) => ({ value, label: value }))}
            selected={selectedTypes}
            setSelected={setSelectedTypes}
          />

          {/* Intake filter */}
          <FilterGroup
            title="Intake"
            options={intakes.map((value) => ({ value, label: value }))}
            selected={selectedIntakes}
            setSelected={setSelectedIntakes}
          />

          {/* Section filter */}
          <FilterGroup
            title="Section"
            options={sections.map((value) => ({ value, label: value }))}
            selected={selectedSections}
            setSelected={setSelectedSections}
          />
        </aside>
      </div>
    </div>
  );
}
