import {
  createContext,
  useCallback,
  useContext,
  useEffect,
  useRef,
  useState,
  type ReactNode
} from 'react';
import { useMotionValue, useMotionValueEvent, useScroll, type MotionValue } from 'motion/react';

const JourneyContext = createContext<MotionValue<number> | undefined>(undefined);

export function useLandingJourneyProgress() {
  return useContext(JourneyContext);
}

const ramp = (value: number, start: number, end: number) => {
  const t = Math.min(1, Math.max(0, (value - start) / (end - start)));
  return t * t * (3 - 2 * t);
};

/** A reversible scroll passage; featured content keeps its normal DOM and reading order. */
export function LandingSpaceJourney({ hero, children }: { hero: ReactNode; children: ReactNode }) {
  const root = useRef<HTMLDivElement>(null);
  const track = useRef<HTMLDivElement>(null);
  const stage = useRef<HTMLDivElement>(null);
  const destination = useRef<HTMLDivElement>(null);
  const progressRef = useRef(0);
  const focusFrame = useRef(0);
  const [ready, setReady] = useState(false);
  const cameraProgress = useMotionValue(0);
  const exitNodes = useRef<HTMLElement[]>([]);
  const { scrollYProgress } = useScroll({ target: track, offset: ['start start', 'end end'] });

  useEffect(() => {
    const viewport = window.matchMedia('(min-height: 420px)');
    const reduced = window.matchMedia('(prefers-reduced-motion: reduce)');
    const header = root.current?.querySelector<HTMLElement>('.ns-space-journey__stage > header');
    const heroSection = root.current?.querySelector<HTMLElement>('.ns-hero');
    const sync = () => {
      const fits =
        (header?.offsetHeight ?? 0) + (heroSection?.offsetHeight ?? 0) <= window.innerHeight + 2;
      setReady(viewport.matches && !reduced.matches && fits);
    };
    exitNodes.current = [
      ...(root.current?.querySelectorAll<HTMLElement>(
        '.ns-hero > .ns-shell, .ns-space-journey__stage > header'
      ) ?? [])
    ];
    sync();
    const observer = new ResizeObserver(sync);
    if (header) observer.observe(header);
    if (heroSection) observer.observe(heroSection);
    viewport.addEventListener('change', sync);
    reduced.addEventListener('change', sync);
    window.addEventListener('resize', sync, { passive: true });
    return () => {
      observer.disconnect();
      cancelAnimationFrame(focusFrame.current);
      viewport.removeEventListener('change', sync);
      reduced.removeEventListener('change', sync);
      window.removeEventListener('resize', sync);
    };
  }, []);

  const update = useCallback(
    (value: number) => {
      const element = root.current;
      if (!element) return;
      const progress = ready ? Math.min(1, Math.max(0, value)) : 0;
      progressRef.current = progress;
      cameraProgress.set(ramp(progress, 0, 0.66));
      const exit = ramp(progress, 0.04, 0.43);
      const enter = ramp(progress, 0.7, 0.98);
      element.style.setProperty('--journey-exit', exit.toFixed(4));
      element.style.setProperty('--journey-enter', enter.toFixed(4));
      element.style.setProperty(
        '--journey-room-opacity',
        (1 - ramp(progress, 0.74, 0.98)).toFixed(4)
      );
      element.dataset.journeyProgress = progress.toFixed(4);
      element.dataset.journeyComplete = String(progress >= 0.999);
      const hidden = exit > 0.99;
      exitNodes.current.forEach((node) => {
        if (node.inert !== hidden) node.inert = hidden;
      });
      if (destination.current)
        destination.current.style.pointerEvents = enter > 0.1 || !ready ? '' : 'none';
    },
    [ready, cameraProgress]
  );

  useMotionValueEvent(scrollYProgress, 'change', update);
  useEffect(() => {
    const element = track.current;
    if (!element) return;
    // Enabling the pinned track changes its height without necessarily firing a scroll event.
    const syncMeasurements = () => {
      const bounds = element.getBoundingClientRect();
      const distance = bounds.height - window.innerHeight;
      const progress = distance > 0 ? Math.min(1, Math.max(0, -bounds.top / distance)) : 0;
      scrollYProgress.set(progress);
      update(progress);
    };
    const observer = new ResizeObserver(syncMeasurements);
    observer.observe(element);
    syncMeasurements();
    return () => observer.disconnect();
  }, [update, scrollYProgress]);

  useEffect(() => {
    const element = destination.current;
    if (!element) return;
    const syncHeight = () => {
      const overflow = Math.max(
        0,
        element.offsetHeight - (stage.current?.clientHeight ?? window.innerHeight)
      );
      root.current?.style.setProperty('--journey-overflow', `${overflow}px`);
    };
    const observer = new ResizeObserver(syncHeight);
    observer.observe(element);
    if (stage.current) observer.observe(stage.current);
    syncHeight();
    return () => observer.disconnect();
  }, []);

  return (
    <JourneyContext.Provider value={cameraProgress}>
      <div ref={root} className='ns-space-journey' data-journey={ready ? 'active' : 'static'}>
        <div ref={track} className='ns-space-journey__track'>
          <div ref={stage} className='ns-space-journey__stage'>
            {hero}
            <div
              ref={destination}
              className='ns-space-journey__destination'
              onFocusCapture={() => {
                if (!ready || progressRef.current >= 0.7) return;
                // Reveal keyboard-focused content after the browser has finished its focus scrolling.
                cancelAnimationFrame(focusFrame.current);
                focusFrame.current = requestAnimationFrame(() => {
                  const bounds = track.current?.getBoundingClientRect();
                  if (!bounds) return;
                  window.scrollTo({
                    top:
                      window.scrollY + bounds.top + Math.max(0, bounds.height - window.innerHeight),
                    behavior: 'instant'
                  });
                });
              }}
            >
              {children}
            </div>
          </div>
        </div>
        <div className='ns-space-journey__overflow' aria-hidden='true' />
      </div>
    </JourneyContext.Provider>
  );
}
