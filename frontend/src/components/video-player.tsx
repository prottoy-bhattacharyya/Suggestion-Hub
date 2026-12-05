import { useCallback, useEffect, useRef, useState } from "react";
import {
  Bookmark,
  BookmarkPlus,
  Keyboard,
  Lightbulb,
  LoaderCircle,
  Maximize,
  Minimize,
  Pause,
  PictureInPicture2,
  Play,
  RectangleHorizontal,
  RotateCcw,
  RotateCw,
  Volume1,
  Volume2,
  VolumeX,
  X,
} from "lucide-react";

/* ==========================================================================
   VideoPlayer
   --------------------------------------------------------------------------
   Put this file at src/components/video-player.tsx.

   Features
     - custom controls with a scrub bar (buffered range, hover time, drag)
     - click / tap to play, double-tap left or right to skip 10 s
     - speed menu, volume with memory, fullscreen, picture-in-picture,
       theater mode
     - resume where you left off (saved per note in localStorage)
     - bookmarks at any moment, shown as markers on the scrub bar
     - ambient light: a soft glow around the player that follows the video
     - keyboard shortcuts (press ? to see them) and OS media controls
   ========================================================================== */

const RATES = [0.5, 0.75, 1, 1.25, 1.5, 1.75, 2];

const SHORTCUTS: [string, string][] = [
  ["Space / K", "Play or pause"],
  ["← / →", "Back / forward 5 s"],
  ["J / L", "Back / forward 10 s"],
  ["↑ / ↓", "Volume up / down"],
  ["M", "Mute"],
  ["F", "Fullscreen"],
  ["T", "Theater mode"],
  ["P", "Picture-in-picture"],
  ["B", "Add a bookmark"],
  ["< / >", "Slower / faster"],
  ["0 – 9", "Jump to 0 – 90%"],
  ["?", "Show this list"],
];

const clamp = (v: number, lo: number, hi: number) => Math.min(hi, Math.max(lo, v));

function fmt(seconds: number) {
  const t = Number.isFinite(seconds) && seconds > 0 ? seconds : 0;
  const h = Math.floor(t / 3600);
  const m = Math.floor((t % 3600) / 60);
  const s = String(Math.floor(t % 60)).padStart(2, "0");

  return h > 0 ? `${h}:${String(m).padStart(2, "0")}:${s}` : `${m}:${s}`;
}

// localStorage can throw (private mode, blocked storage), so always guard it.
function readStore(key: string): string | null {
  try {
    return window.localStorage.getItem(key);
  } catch {
    return null;
  }
}

function writeStore(key: string, value: string) {
  try {
    window.localStorage.setItem(key, value);
  } catch {
    /* storage is optional */
  }
}

function removeStore(key: string) {
  try {
    window.localStorage.removeItem(key);
  } catch {
    /* storage is optional */
  }
}

type VideoPlayerProps = {
  src: string;
  title: string;
  noteId: number;
  theater: boolean;
  onToggleTheater: () => void;
};

export function VideoPlayer({ src, title, noteId, theater, onToggleTheater }: VideoPlayerProps) {
  const containerRef = useRef<HTMLDivElement>(null);
  const videoRef = useRef<HTMLVideoElement>(null);
  const trackRef = useRef<HTMLDivElement>(null);
  const playedRef = useRef<HTMLDivElement>(null);
  const bufferedRef = useRef<HTMLDivElement>(null);
  const thumbRef = useRef<HTMLDivElement>(null);
  const canvasRef = useRef<HTMLCanvasElement>(null);

  const durRef = useRef(0);
  const reducedRef = useRef(false);
  const hideTimerRef = useRef<number | null>(null);
  const toastTimerRef = useRef<number | null>(null);
  const tapTimerRef = useRef<number | null>(null);
  const lastTapRef = useRef<{ time: number; side: string } | null>(null);
  const lastSavedRef = useRef(0);
  const overControlsRef = useRef(false);

  const progressKey = `vp:progress:${noteId}`;
  const bookmarkKey = `vp:bookmarks:${noteId}`;

  const [playing, setPlaying] = useState(false);
  const [buffering, setBuffering] = useState(false);
  const [ended, setEnded] = useState(false);
  const [error, setError] = useState(false);
  const [currentTime, setCurrentTime] = useState(0);
  const [duration, setDuration] = useState(0);
  const [volume, setVolume] = useState(1);
  const [muted, setMuted] = useState(false);
  const [rate, setRate] = useState(1);
  const [fullscreen, setFullscreen] = useState(false);
  const [pip, setPip] = useState(false);
  const [controlsVisible, setControlsVisible] = useState(true);
  const [scrubbing, setScrubbing] = useState(false);
  const [hover, setHover] = useState<{ x: number; time: number } | null>(null);
  const [speedOpen, setSpeedOpen] = useState(false);
  const [helpOpen, setHelpOpen] = useState(false);
  const [ambient, setAmbient] = useState(true);
  const [remaining, setRemaining] = useState(false);
  const [resumeAt, setResumeAt] = useState<number | null>(null);
  const [bookmarks, setBookmarks] = useState<number[]>([]);
  const [toast, setToast] = useState<{ text: string; key: number } | null>(null);
  const [flash, setFlash] = useState<{ side: "left" | "right"; key: number } | null>(null);
  const [started, setStarted] = useState(false);

  const pipSupported =
    typeof document !== "undefined" &&
    "pictureInPictureEnabled" in document &&
    Boolean((document as Document & { pictureInPictureEnabled?: boolean }).pictureInPictureEnabled);

  /* ---- small helpers ---- */

  const notify = useCallback((text: string) => {
    setToast({ text, key: Date.now() });

    if (toastTimerRef.current !== null) window.clearTimeout(toastTimerRef.current);
    toastTimerRef.current = window.setTimeout(() => setToast(null), 1300);
  }, []);

  // The progress bar is painted straight into the DOM so it moves smoothly
  // without re-rendering React sixty times a second.
  const paint = (t: number) => {
    const d = durRef.current;
    if (!d) return;

    const percent = `${clamp(t / d, 0, 1) * 100}%`;
    if (playedRef.current) playedRef.current.style.width = percent;
    if (thumbRef.current) thumbRef.current.style.left = percent;
  };

  const paintBuffered = () => {
    const v = videoRef.current;
    const d = durRef.current;
    if (!v || !d || !bufferedRef.current) return;

    let end = 0;
    for (let i = 0; i < v.buffered.length; i++) {
      if (v.buffered.start(i) <= v.currentTime && v.buffered.end(i) >= v.currentTime) {
        end = v.buffered.end(i);
        break;
      }
    }
    bufferedRef.current.style.width = `${clamp(end / d, 0, 1) * 100}%`;
  };

  const togglePlay = () => {
    const v = videoRef.current;
    if (!v) return;

    if (v.paused || v.ended) {
      void v.play().catch(() => undefined);
    } else {
      v.pause();
    }
  };

  const seekTo = (time: number) => {
    const v = videoRef.current;
    if (!v) return;

    const t = clamp(time, 0, durRef.current || time);
    v.currentTime = t;
    setCurrentTime(t);
    paint(t);
    setEnded(false);
  };

  const seekBy = (delta: number, side?: "left" | "right") => {
    const v = videoRef.current;
    if (!v) return;

    seekTo(v.currentTime + delta);
    if (side) setFlash({ side, key: Date.now() });
  };

  const setVolumeTo = (value: number) => {
    const v = videoRef.current;
    if (!v) return;

    const next = clamp(value, 0, 1);
    v.volume = next;
    v.muted = next === 0;
    writeStore("vp:volume", String(next));
    writeStore("vp:muted", v.muted ? "1" : "0");
  };

  const toggleMute = () => {
    const v = videoRef.current;
    if (!v) return;

    v.muted = !v.muted;
    if (!v.muted && v.volume === 0) v.volume = 0.5;
    writeStore("vp:muted", v.muted ? "1" : "0");
    notify(v.muted ? "Muted" : `Volume ${Math.round(v.volume * 100)}%`);
  };

  const setSpeed = (value: number) => {
    const v = videoRef.current;
    if (!v) return;

    v.playbackRate = value;
    writeStore("vp:rate", String(value));
    notify(`Speed ${value}×`);
  };

  const stepSpeed = (direction: 1 | -1) => {
    const index = RATES.indexOf(rate);
    const next = RATES[clamp((index === -1 ? 2 : index) + direction, 0, RATES.length - 1)];
    setSpeed(next);
  };

  const toggleFullscreen = () => {
    const el = containerRef.current;
    const v = videoRef.current as
      (HTMLVideoElement & { webkitEnterFullscreen?: () => void }) | null;

    if (document.fullscreenElement) {
      void document.exitFullscreen?.();
    } else if (el?.requestFullscreen) {
      void el.requestFullscreen().catch(() => undefined);
    } else if (v?.webkitEnterFullscreen) {
      // iPhone Safari only allows fullscreen on the <video> itself.
      v.webkitEnterFullscreen();
    }
  };

  const togglePip = async () => {
    const v = videoRef.current;
    if (!v || !pipSupported) return;

    try {
      if (document.pictureInPictureElement) await document.exitPictureInPicture();
      else await v.requestPictureInPicture();
    } catch {
      notify("Picture-in-picture isn't available");
    }
  };

  const addBookmark = () => {
    const v = videoRef.current;
    if (!v) return;

    const t = Math.floor(v.currentTime);
    if (bookmarks.some((b) => Math.abs(b - t) < 2)) {
      notify("Already bookmarked");
      return;
    }

    const next = [...bookmarks, t].sort((a, b) => a - b);
    setBookmarks(next);
    writeStore(bookmarkKey, JSON.stringify(next));
    notify(`Bookmarked ${fmt(t)}`);
  };

  const removeBookmark = (time: number) => {
    const next = bookmarks.filter((b) => b !== time);
    setBookmarks(next);
    writeStore(bookmarkKey, JSON.stringify(next));
  };

  // Controls fade out after a moment of inactivity while the video plays.
  const showControls = useCallback(() => {
    setControlsVisible(true);

    if (hideTimerRef.current !== null) window.clearTimeout(hideTimerRef.current);
    hideTimerRef.current = window.setTimeout(() => {
      const v = videoRef.current;
      if (v && !v.paused && !overControlsRef.current) setControlsVisible(false);
    }, 2800);
  }, []);

  const drawAmbient = useCallback(() => {
    const v = videoRef.current;
    const c = canvasRef.current;
    if (!v || !c || v.readyState < 2) return;

    try {
      c.getContext("2d")?.drawImage(v, 0, 0, c.width, c.height);
    } catch {
      /* the frame isn't ready yet */
    }
  }, []);

  /* ---- setup ---- */

  // Restore saved preferences, bookmarks and the reduced-motion setting.
  useEffect(() => {
    reducedRef.current = window.matchMedia("(prefers-reduced-motion: reduce)").matches;

    const v = videoRef.current;
    if (v) {
      const savedVolume = readStore("vp:volume");
      if (savedVolume !== null && Number.isFinite(Number(savedVolume))) {
        v.volume = clamp(Number(savedVolume), 0, 1);
      }

      v.muted = readStore("vp:muted") === "1";

      const savedRate = Number(readStore("vp:rate"));
      if (RATES.includes(savedRate)) v.playbackRate = savedRate;

      setVolume(v.volume);
      setMuted(v.muted);
      setRate(v.playbackRate);
    }

    const savedAmbient = readStore("vp:ambient");
    if (savedAmbient !== null) setAmbient(savedAmbient === "1");

    try {
      const parsed = JSON.parse(readStore(bookmarkKey) ?? "[]");
      if (Array.isArray(parsed)) {
        setBookmarks(
          parsed.filter((n): n is number => typeof n === "number").sort((a, b) => a - b),
        );
      }
    } catch {
      /* ignore corrupted bookmarks */
    }
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, []);

  // Smooth progress bar while playing.
  useEffect(() => {
    if (!playing) return;

    let id = 0;
    const loop = () => {
      const v = videoRef.current;
      if (v) paint(v.currentTime);
      id = requestAnimationFrame(loop);
    };
    id = requestAnimationFrame(loop);

    return () => cancelAnimationFrame(id);
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [playing]);

  // Ambient light: a tiny copy of the current frame, blurred behind the player.
  useEffect(() => {
    if (!ambient || reducedRef.current) return;

    drawAmbient();
    if (!playing) return;

    const id = window.setInterval(drawAmbient, 120);
    return () => window.clearInterval(id);
  }, [ambient, playing, drawAmbient]);

  // Fullscreen and picture-in-picture state.
  useEffect(() => {
    const onChange = () => setFullscreen(Boolean(document.fullscreenElement));
    document.addEventListener("fullscreenchange", onChange);
    return () => document.removeEventListener("fullscreenchange", onChange);
  }, []);

  // Picture-in-picture is reported by DOM events on the <video>.
  useEffect(() => {
    const v = videoRef.current;
    if (!v) return;

    const enter = () => setPip(true);
    const leave = () => setPip(false);

    v.addEventListener("enterpictureinpicture", enter);
    v.addEventListener("leavepictureinpicture", leave);

    return () => {
      v.removeEventListener("enterpictureinpicture", enter);
      v.removeEventListener("leavepictureinpicture", leave);
    };
  }, []);

  // Close the speed menu when clicking elsewhere.
  useEffect(() => {
    if (!speedOpen) return;

    const close = (e: PointerEvent) => {
      if (!(e.target as HTMLElement).closest("[data-speed-menu]")) setSpeedOpen(false);
    };

    document.addEventListener("pointerdown", close);
    return () => document.removeEventListener("pointerdown", close);
  }, [speedOpen]);

  // Hide the "resume" prompt after a while.
  useEffect(() => {
    if (resumeAt === null) return;

    const id = window.setTimeout(() => setResumeAt(null), 9000);
    return () => window.clearTimeout(id);
  }, [resumeAt]);

  // Lock screen and headset controls.
  useEffect(() => {
    if (!("mediaSession" in navigator)) return;

    navigator.mediaSession.metadata = new MediaMetadata({ title });
    navigator.mediaSession.setActionHandler("play", () => void videoRef.current?.play());
    navigator.mediaSession.setActionHandler("pause", () => videoRef.current?.pause());
    navigator.mediaSession.setActionHandler("seekbackward", () => seekBy(-10));
    navigator.mediaSession.setActionHandler("seekforward", () => seekBy(10));

    return () => {
      (["play", "pause", "seekbackward", "seekforward"] as const).forEach((action) =>
        navigator.mediaSession.setActionHandler(action, null),
      );
    };
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [title]);

  // Save the position when leaving the page, and clean up timers.
  useEffect(() => {
    return () => {
      const v = videoRef.current;
      if (v && v.duration && v.currentTime > 5 && v.currentTime < v.duration - 10) {
        writeStore(progressKey, String(Math.floor(v.currentTime)));
      }

      [hideTimerRef, toastTimerRef, tapTimerRef].forEach((ref) => {
        if (ref.current !== null) window.clearTimeout(ref.current);
      });
    };
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, []);

  /* ---- scrub bar ---- */

  const fractionAt = (clientX: number) => {
    const rect = trackRef.current?.getBoundingClientRect();
    if (!rect || rect.width === 0) return 0;
    return clamp((clientX - rect.left) / rect.width, 0, 1);
  };

  function onTrackPointerDown(e: React.PointerEvent<HTMLDivElement>) {
    e.preventDefault();
    e.currentTarget.setPointerCapture(e.pointerId);
    setScrubbing(true);
    seekTo(fractionAt(e.clientX) * durRef.current);
  }

  function onTrackPointerMove(e: React.PointerEvent<HTMLDivElement>) {
    const fraction = fractionAt(e.clientX);
    const rect = trackRef.current?.getBoundingClientRect();

    setHover({ x: fraction * (rect?.width ?? 0), time: fraction * durRef.current });
    if (scrubbing) seekTo(fraction * durRef.current);
  }

  function onTrackPointerUp(e: React.PointerEvent<HTMLDivElement>) {
    if (e.currentTarget.hasPointerCapture(e.pointerId)) {
      e.currentTarget.releasePointerCapture(e.pointerId);
    }
    setScrubbing(false);
  }

  /* ---- tap, double-tap and keyboard ---- */

  // One tap toggles play. Two quick taps on the left or right third skip
  // 10 seconds; two quick taps in the middle toggle fullscreen.
  function onSurfacePointerUp(e: React.PointerEvent<HTMLDivElement>) {
    if (e.button !== 0) return;

    const rect = e.currentTarget.getBoundingClientRect();
    const x = (e.clientX - rect.left) / rect.width;
    const side = x < 0.33 ? "left" : x > 0.67 ? "right" : "middle";
    const now = Date.now();
    const last = lastTapRef.current;

    showControls();

    if (last && now - last.time < 280 && last.side === side) {
      if (tapTimerRef.current !== null) window.clearTimeout(tapTimerRef.current);
      lastTapRef.current = null;

      if (side === "left") seekBy(-10, "left");
      else if (side === "right") seekBy(10, "right");
      else toggleFullscreen();
      return;
    }

    lastTapRef.current = { time: now, side };
    tapTimerRef.current = window.setTimeout(() => {
      lastTapRef.current = null;
      togglePlay();
    }, 280);
  }

  function onKeyDown(e: React.KeyboardEvent<HTMLDivElement>) {
    if (e.metaKey || e.ctrlKey || e.altKey) return;

    const v = videoRef.current;
    if (!v) return;

    // Let a focused button handle its own Space / Enter.
    const onButton = (e.target as HTMLElement).tagName === "BUTTON";
    if (onButton && (e.key === " " || e.key === "Enter")) return;

    showControls();

    switch (e.key) {
      case " ":
      case "k":
        togglePlay();
        break;
      case "ArrowLeft":
        seekBy(-5, "left");
        break;
      case "ArrowRight":
        seekBy(5, "right");
        break;
      case "j":
        seekBy(-10, "left");
        break;
      case "l":
        seekBy(10, "right");
        break;
      case "ArrowUp":
        setVolumeTo(v.volume + 0.05);
        notify(`Volume ${Math.round(clamp(v.volume + 0.05, 0, 1) * 100)}%`);
        break;
      case "ArrowDown":
        setVolumeTo(v.volume - 0.05);
        notify(`Volume ${Math.round(clamp(v.volume - 0.05, 0, 1) * 100)}%`);
        break;
      case "m":
        toggleMute();
        break;
      case "f":
        toggleFullscreen();
        break;
      case "t":
        onToggleTheater();
        break;
      case "p":
        void togglePip();
        break;
      case "b":
        addBookmark();
        break;
      case "<":
        stepSpeed(-1);
        break;
      case ">":
        stepSpeed(1);
        break;
      case "Home":
        seekTo(0);
        break;
      case "End":
        seekTo(durRef.current);
        break;
      case "?":
        setHelpOpen((open) => !open);
        break;
      case "Escape":
        setHelpOpen(false);
        setSpeedOpen(false);
        return;
      default:
        if (/^[0-9]$/.test(e.key)) {
          seekTo((Number(e.key) / 10) * durRef.current);
          break;
        }
        return;
    }

    e.preventDefault();
  }

  /* ---- video events ---- */

  function onLoadedMetadata() {
    const v = videoRef.current;
    if (!v) return;

    durRef.current = v.duration;
    setDuration(v.duration);
    paint(v.currentTime);

    const saved = Number(readStore(progressKey));
    if (Number.isFinite(saved) && saved > 5 && saved < v.duration - 10) {
      setResumeAt(saved);
    }
  }

  function onTimeUpdate() {
    const v = videoRef.current;
    if (!v) return;

    setCurrentTime(v.currentTime);
    paintBuffered();

    // Remember where you were, at most every 3 seconds.
    if (Math.abs(v.currentTime - lastSavedRef.current) >= 3 && v.currentTime > 5) {
      lastSavedRef.current = v.currentTime;
      writeStore(progressKey, String(Math.floor(v.currentTime)));
    }
  }

  const volumeIcon =
    muted || volume === 0 ? (
      <VolumeX className="h-5 w-5" />
    ) : volume < 0.5 ? (
      <Volume1 className="h-5 w-5" />
    ) : (
      <Volume2 className="h-5 w-5" />
    );

  const iconBtn =
    "grid h-9 w-9 shrink-0 place-items-center rounded-full text-white/90 transition-all hover:bg-white/15 hover:text-white focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-white/70 active:scale-90";

  const controlsShown = controlsVisible || !playing || scrubbing || speedOpen;

  return (
    <div>
      <style>{`
        .vp:fullscreen { border-radius: 0; max-height: none; aspect-ratio: auto; width: 100vw; height: 100vh; }
        .vp:fullscreen video { height: 100%; }
        @keyframes vp-flash { 0% { opacity: 0; transform: scale(.8); } 25% { opacity: 1; transform: scale(1); } 100% { opacity: 0; transform: scale(1.1); } }
        .vp-flash { animation: vp-flash .6s ease-out both; }
        @keyframes vp-pop { from { opacity: 0; transform: translateY(6px) scale(.96); } to { opacity: 1; transform: none; } }
        .vp-pop { animation: vp-pop .2s ease-out both; }
        @keyframes vp-pulse { 0% { transform: scale(1); opacity: .6; } 100% { transform: scale(1.7); opacity: 0; } }
        .vp-pulse { animation: vp-pulse 1.8s ease-out infinite; }
        @media (prefers-reduced-motion: reduce) {
          .vp-flash, .vp-pop, .vp-pulse { animation: none; }
        }
      `}</style>

      <div className="relative">
        {/* Ambient light behind the player */}
        {ambient && !error && (
          <canvas
            ref={canvasRef}
            width={32}
            height={18}
            aria-hidden="true"
            className="pointer-events-none absolute left-[-6%] top-[-10%] h-[120%] w-[112%] opacity-70 blur-3xl saturate-150"
          />
        )}

        <div
          ref={containerRef}
          tabIndex={0}
          role="region"
          aria-label={`Video player: ${title}`}
          onKeyDown={onKeyDown}
          onPointerMove={showControls}
          onPointerLeave={() => {
            if (playing && !overControlsRef.current) setControlsVisible(false);
          }}
          className={`vp relative w-full overflow-hidden rounded-2xl bg-black shadow-2xl shadow-black/40 outline-none ring-1 ring-white/10 focus-visible:ring-2 focus-visible:ring-primary/60 ${
            theater ? "max-h-[78vh] aspect-video" : "max-h-[70vh] aspect-video"
          } ${controlsShown ? "" : "cursor-none"}`}
        >
          <video
            ref={videoRef}
            src={src}
            playsInline
            preload="metadata"
            className="h-full w-full object-contain"
            onLoadedMetadata={onLoadedMetadata}
            onDurationChange={(e) => {
              durRef.current = e.currentTarget.duration;
              setDuration(e.currentTarget.duration);
            }}
            onLoadedData={drawAmbient}
            onSeeked={drawAmbient}
            onTimeUpdate={onTimeUpdate}
            onProgress={paintBuffered}
            onPlay={() => {
              setPlaying(true);
              setStarted(true);
              setEnded(false);
              setResumeAt(null);
              showControls();
            }}
            onPause={() => {
              setPlaying(false);
              setControlsVisible(true);
            }}
            onWaiting={() => setBuffering(true)}
            onPlaying={() => setBuffering(false)}
            onCanPlay={() => setBuffering(false)}
            onEnded={() => {
              setEnded(true);
              setPlaying(false);
              setControlsVisible(true);
              removeStore(progressKey);
            }}
            onError={() => setError(true)}
            onVolumeChange={(e) => {
              setVolume(e.currentTarget.volume);
              setMuted(e.currentTarget.muted);
            }}
            onRateChange={(e) => setRate(e.currentTarget.playbackRate)}
          >
            Your browser cannot play this video.
          </video>

          {/* Click, tap and double-tap surface */}
          <div
            className="absolute inset-0 z-10 touch-manipulation"
            onPointerUp={onSurfacePointerUp}
            aria-hidden="true"
          />

          {/* Buffering */}
          {buffering && !error && (
            <div className="pointer-events-none absolute inset-0 z-10 grid place-items-center">
              <LoaderCircle className="h-12 w-12 animate-spin text-white/90 drop-shadow-lg motion-reduce:animate-none" />
            </div>
          )}

          {/* Big play button before the first play and while paused */}
          {!playing && !buffering && !ended && !error && (
            <div className="pointer-events-none absolute inset-0 z-10 grid place-items-center">
              <span className="relative grid h-20 w-20 place-items-center rounded-full bg-primary text-primary-foreground shadow-2xl shadow-primary/50">
                {!started && (
                  <span
                    className="vp-pulse absolute inset-0 rounded-full bg-primary"
                    aria-hidden="true"
                  />
                )}
                <Play className="relative h-9 w-9 translate-x-0.5 fill-current" />
              </span>
            </div>
          )}

          {/* Replay at the end */}
          {ended && !error && (
            <div className="absolute inset-0 z-20 grid place-items-center bg-black/55 backdrop-blur-[2px]">
              <button
                type="button"
                onClick={() => {
                  seekTo(0);
                  togglePlay();
                }}
                className="inline-flex items-center gap-2 rounded-full bg-primary px-6 py-3 text-sm font-semibold text-primary-foreground shadow-xl shadow-primary/40 transition-transform hover:-translate-y-0.5 active:scale-95"
              >
                <RotateCcw className="h-4 w-4" /> Watch again
              </button>
            </div>
          )}

          {/* Skip flash */}
          {flash && (
            <div
              key={flash.key}
              className={`vp-flash pointer-events-none absolute top-1/2 z-10 grid h-24 w-24 -translate-y-1/2 place-items-center rounded-full bg-white/20 text-sm font-semibold text-white backdrop-blur ${
                flash.side === "left" ? "left-[12%]" : "right-[12%]"
              }`}
            >
              <span className="flex flex-col items-center gap-0.5">
                {flash.side === "left" ? (
                  <RotateCcw className="h-5 w-5" />
                ) : (
                  <RotateCw className="h-5 w-5" />
                )}
                10s
              </span>
            </div>
          )}

          {/* Toast */}
          {toast && (
            <div
              key={toast.key}
              className="vp-pop pointer-events-none absolute left-1/2 top-4 z-30 -translate-x-1/2 rounded-full bg-black/70 px-4 py-1.5 text-xs font-medium text-white backdrop-blur"
              role="status"
            >
              {toast.text}
            </div>
          )}

          {/* Resume prompt */}
          {resumeAt !== null && !started && (
            <div className="vp-pop absolute bottom-24 left-4 z-30 flex items-center gap-3 rounded-2xl border border-white/15 bg-black/75 px-4 py-3 text-sm text-white shadow-xl backdrop-blur">
              <span>
                Continue from <span className="font-semibold">{fmt(resumeAt)}</span>?
              </span>
              <button
                type="button"
                onClick={() => {
                  seekTo(resumeAt);
                  setResumeAt(null);
                  notify("Resumed");
                  togglePlay();
                }}
                className="rounded-full bg-primary px-3 py-1 text-xs font-semibold text-primary-foreground transition-transform hover:scale-105"
              >
                Resume
              </button>
              <button
                type="button"
                onClick={() => {
                  removeStore(progressKey);
                  setResumeAt(null);
                }}
                className="text-xs font-medium text-white/70 hover:text-white"
              >
                Start over
              </button>
            </div>
          )}

          {/* Error */}
          {error && (
            <div className="absolute inset-0 z-30 grid place-items-center bg-black px-6 text-center text-white">
              <div>
                <p className="text-base font-semibold">This video can't be played</p>
                <p className="mt-1 text-sm text-white/70">
                  The file may be missing or in a format your browser doesn't support.
                </p>
                <a
                  href={src}
                  target="_blank"
                  rel="noopener noreferrer"
                  className="mt-4 inline-block rounded-full bg-white/15 px-4 py-2 text-sm font-medium hover:bg-white/25"
                >
                  Open the file directly
                </a>
              </div>
            </div>
          )}

          {/* Shortcut help */}
          {helpOpen && (
            <div className="vp-pop absolute inset-0 z-40 grid place-items-center bg-black/80 p-6 backdrop-blur-sm">
              <div className="w-full max-w-md rounded-2xl border border-white/15 bg-zinc-900/90 p-5 text-white shadow-2xl">
                <div className="mb-3 flex items-center justify-between">
                  <p className="text-sm font-semibold">Keyboard shortcuts</p>
                  <button
                    type="button"
                    onClick={() => setHelpOpen(false)}
                    aria-label="Close shortcuts"
                    className={iconBtn}
                  >
                    <X className="h-4 w-4" />
                  </button>
                </div>
                <dl className="grid grid-cols-[auto_1fr] gap-x-4 gap-y-2 text-sm">
                  {SHORTCUTS.map(([keys, action]) => (
                    <div key={keys} className="contents">
                      <dt>
                        <kbd className="rounded-md border border-white/20 bg-white/10 px-2 py-0.5 font-mono text-xs">
                          {keys}
                        </kbd>
                      </dt>
                      <dd className="text-white/75">{action}</dd>
                    </div>
                  ))}
                </dl>
              </div>
            </div>
          )}

          {/* Controls */}
          <div
            className={`absolute inset-x-0 bottom-0 z-20 bg-gradient-to-t from-black/90 via-black/50 to-transparent px-3 pb-2.5 pt-16 transition-opacity duration-300 sm:px-4 ${
              controlsShown ? "opacity-100" : "pointer-events-none opacity-0"
            }`}
            onPointerEnter={() => {
              overControlsRef.current = true;
            }}
            onPointerLeave={() => {
              overControlsRef.current = false;
            }}
          >
            {/* Scrub bar */}
            <div
              ref={trackRef}
              role="slider"
              tabIndex={0}
              aria-label="Seek"
              aria-valuemin={0}
              aria-valuemax={Math.floor(duration)}
              aria-valuenow={Math.floor(currentTime)}
              aria-valuetext={`${fmt(currentTime)} of ${fmt(duration)}`}
              className="group relative h-6 cursor-pointer touch-none outline-none"
              onPointerDown={onTrackPointerDown}
              onPointerMove={onTrackPointerMove}
              onPointerUp={onTrackPointerUp}
              onPointerCancel={onTrackPointerUp}
              onPointerLeave={() => !scrubbing && setHover(null)}
            >
              <div className="absolute inset-x-0 top-1/2 h-1 -translate-y-1/2 rounded-full bg-white/25 transition-all group-hover:h-1.5 group-focus-visible:h-1.5">
                <div
                  ref={bufferedRef}
                  className="absolute inset-y-0 left-0 rounded-full bg-white/30"
                />
                <div
                  ref={playedRef}
                  className="absolute inset-y-0 left-0 rounded-full bg-primary shadow-[0_0_12px_hsl(var(--primary))]"
                />

                {/* Bookmark markers */}
                {duration > 0 &&
                  bookmarks.map((b) => (
                    <span
                      key={b}
                      className="absolute top-1/2 h-2.5 w-2.5 -translate-x-1/2 -translate-y-1/2 rotate-45 rounded-[2px] bg-amber-300 ring-1 ring-black/40"
                      style={{ left: `${(b / duration) * 100}%` }}
                      aria-hidden="true"
                    />
                  ))}

                <div
                  ref={thumbRef}
                  className="absolute top-1/2 h-3.5 w-3.5 -translate-x-1/2 -translate-y-1/2 scale-0 rounded-full bg-white shadow-lg transition-transform group-hover:scale-100 group-focus-visible:scale-100"
                  style={scrubbing ? { transform: "translate(-50%, -50%) scale(1.2)" } : undefined}
                />
              </div>

              {hover && duration > 0 && (
                <div
                  className="pointer-events-none absolute bottom-full mb-1 -translate-x-1/2 rounded-md bg-black/85 px-2 py-1 text-[11px] font-medium tabular-nums text-white"
                  style={{ left: clamp(hover.x, 24, (trackRef.current?.clientWidth ?? 0) - 24) }}
                >
                  {fmt(hover.time)}
                </div>
              )}
            </div>

            {/* Buttons */}
            <div className="mt-1 flex items-center gap-0.5 text-white sm:gap-1">
              <button
                type="button"
                onClick={togglePlay}
                aria-label={playing ? "Pause" : "Play"}
                className={iconBtn}
              >
                {playing ? (
                  <Pause className="h-5 w-5 fill-current" />
                ) : (
                  <Play className="h-5 w-5 fill-current" />
                )}
              </button>

              <button
                type="button"
                onClick={() => seekBy(-10, "left")}
                aria-label="Back 10 seconds"
                className={`${iconBtn} hidden sm:grid`}
              >
                <RotateCcw className="h-[18px] w-[18px]" />
              </button>
              <button
                type="button"
                onClick={() => seekBy(10, "right")}
                aria-label="Forward 10 seconds"
                className={`${iconBtn} hidden sm:grid`}
              >
                <RotateCw className="h-[18px] w-[18px]" />
              </button>

              {/* Volume */}
              <div className="group flex items-center">
                <button
                  type="button"
                  onClick={toggleMute}
                  aria-label={muted ? "Unmute" : "Mute"}
                  className={iconBtn}
                >
                  {volumeIcon}
                </button>
                <input
                  type="range"
                  min={0}
                  max={1}
                  step={0.02}
                  value={muted ? 0 : volume}
                  onChange={(e) => setVolumeTo(Number(e.target.value))}
                  aria-label="Volume"
                  className="hidden h-1 w-0 cursor-pointer opacity-0 transition-all duration-200 group-hover:ml-1 group-hover:w-20 group-hover:opacity-100 focus-visible:ml-1 focus-visible:w-20 focus-visible:opacity-100 sm:block"
                  style={{ accentColor: "hsl(var(--primary))" }}
                />
              </div>

              <button
                type="button"
                onClick={() => setRemaining((r) => !r)}
                className="ml-1 rounded-md px-1.5 py-1 text-xs font-medium tabular-nums text-white/90 hover:bg-white/10"
                aria-label="Toggle time remaining"
              >
                {remaining
                  ? `-${fmt(Math.max(0, duration - currentTime))}`
                  : `${fmt(currentTime)} / ${fmt(duration)}`}
              </button>

              <div className="flex-1" />

              <button
                type="button"
                onClick={addBookmark}
                aria-label="Add bookmark"
                title="Bookmark this moment (B)"
                className={iconBtn}
              >
                <BookmarkPlus className="h-[18px] w-[18px]" />
              </button>

              {/* Speed */}
              <div className="relative" data-speed-menu>
                <button
                  type="button"
                  onClick={() => setSpeedOpen((open) => !open)}
                  aria-label="Playback speed"
                  aria-expanded={speedOpen}
                  className="grid h-9 min-w-9 place-items-center rounded-full px-2 text-xs font-semibold tabular-nums text-white/90 transition-all hover:bg-white/15 hover:text-white focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-white/70"
                >
                  {rate}×
                </button>

                {speedOpen && (
                  <div className="vp-pop absolute bottom-full right-0 mb-2 w-28 overflow-hidden rounded-xl border border-white/15 bg-zinc-900/95 py-1 shadow-2xl backdrop-blur">
                    {RATES.map((r) => (
                      <button
                        key={r}
                        type="button"
                        onClick={() => {
                          setSpeed(r);
                          setSpeedOpen(false);
                        }}
                        className={`flex w-full items-center justify-between px-3 py-1.5 text-sm hover:bg-white/10 ${
                          r === rate ? "font-semibold text-primary" : "text-white/85"
                        }`}
                      >
                        {r === 1 ? "Normal" : `${r}×`}
                        {r === rate && <span className="h-1.5 w-1.5 rounded-full bg-primary" />}
                      </button>
                    ))}
                  </div>
                )}
              </div>

              <button
                type="button"
                onClick={() => {
                  setAmbient((on) => {
                    writeStore("vp:ambient", on ? "0" : "1");
                    return !on;
                  });
                }}
                aria-label="Ambient light"
                aria-pressed={ambient}
                title="Ambient light"
                className={`${iconBtn} ${ambient ? "text-amber-300" : ""}`}
              >
                <Lightbulb className="h-[18px] w-[18px]" />
              </button>

              {pipSupported && (
                <button
                  type="button"
                  onClick={() => void togglePip()}
                  aria-label="Picture in picture"
                  aria-pressed={pip}
                  className={`${iconBtn} hidden sm:grid`}
                >
                  <PictureInPicture2 className="h-[18px] w-[18px]" />
                </button>
              )}

              <button
                type="button"
                onClick={() => setHelpOpen(true)}
                aria-label="Keyboard shortcuts"
                className={`${iconBtn} hidden sm:grid`}
              >
                <Keyboard className="h-[18px] w-[18px]" />
              </button>

              <button
                type="button"
                onClick={onToggleTheater}
                aria-label="Theater mode"
                aria-pressed={theater}
                className={`${iconBtn} hidden lg:grid`}
              >
                <RectangleHorizontal className="h-5 w-5" />
              </button>

              <button
                type="button"
                onClick={toggleFullscreen}
                aria-label={fullscreen ? "Exit fullscreen" : "Fullscreen"}
                className={iconBtn}
              >
                {fullscreen ? <Minimize className="h-5 w-5" /> : <Maximize className="h-5 w-5" />}
              </button>
            </div>
          </div>
        </div>
      </div>

      {/* Bookmarks */}
      <div className="relative mt-4 flex flex-wrap items-center gap-2 text-sm">
        <span className="inline-flex items-center gap-1.5 text-xs font-medium text-muted-foreground">
          <Bookmark className="h-3.5 w-3.5" /> Bookmarks
        </span>

        {bookmarks.length === 0 ? (
          <span className="text-xs text-muted-foreground">
            Press{" "}
            <kbd className="rounded border border-border bg-background px-1.5 py-0.5 font-mono text-[10px]">
              B
            </kbd>{" "}
            while watching to save a moment.
          </span>
        ) : (
          bookmarks.map((b) => (
            <span
              key={b}
              className="group/chip inline-flex items-center overflow-hidden rounded-full border border-amber-400/40 bg-amber-400/10 text-xs font-medium tabular-nums"
            >
              <button
                type="button"
                onClick={() => {
                  seekTo(b);
                  void videoRef.current?.play().catch(() => undefined);
                }}
                className="px-3 py-1 transition-colors hover:bg-amber-400/20"
                aria-label={`Jump to ${fmt(b)}`}
              >
                {fmt(b)}
              </button>
              <button
                type="button"
                onClick={() => removeBookmark(b)}
                aria-label={`Remove bookmark at ${fmt(b)}`}
                className="px-1.5 py-1 text-muted-foreground transition-colors hover:bg-destructive/15 hover:text-destructive"
              >
                <X className="h-3 w-3" />
              </button>
            </span>
          ))
        )}
      </div>
    </div>
  );
}
