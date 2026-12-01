export interface ContentBounds {
  left: number;
  right: number;
  top: number;
  bottom: number;
}

export interface ContentMask {
  rectangles: Float32Array;
  count: number;
  feather: [number, number];
}
const clampUv = (value: number) => Math.max(0, Math.min(1, value));

/** Convert actual content bounds to the framebuffer's bottom-left UV coordinates. */
export function getContentMask(background: ContentBounds, targets: ContentBounds[]): ContentMask {
  const width = background.right - background.left;
  const height = background.bottom - background.top;
  const rectangles = new Float32Array(16);
  if (width <= 0 || height <= 0) return { rectangles, count: 0, feather: [1, 1] };
  let count = 0;
  for (const target of targets) {
    if (
      target.right <= target.left ||
      target.bottom <= target.top ||
      target.right <= background.left ||
      target.left >= background.right ||
      target.bottom <= background.top ||
      target.top >= background.bottom
    )
      continue;
    rectangles.set(
      [
        clampUv((target.left - background.left - 6) / width),
        clampUv((background.bottom - target.bottom - 6) / height),
        clampUv((target.right - background.left + 6) / width),
        clampUv((background.bottom - target.top + 6) / height)
      ],
      count * 4
    );
    if (++count === 4) break;
  }
  return { rectangles, count, feather: [56 / width, 40 / height] };
}

/** Measure on content/layout changes, never in the animation or pointer-move loop. */
export function observeContentMask(container: HTMLElement, selector: string, wake: () => void) {
  const scope = container.closest('section') ?? container.parentElement ?? container;
  let stopped = false;
  let mask = getContentMask(container.getBoundingClientRect(), []);
  const resizeObserver = new ResizeObserver(measure);
  function measure() {
    if (stopped) return;
    const targets = [...scope.querySelectorAll<HTMLElement>(selector)].slice(0, 4);
    const bounds = targets.map((target) => target.getBoundingClientRect());
    // One continuous quiet area avoids alternating opaque and transparent bands between text lines.
    const copyBounds = bounds.length
      ? [
          {
            left: Math.min(...bounds.map((bound) => bound.left)),
            right: Math.max(...bounds.map((bound) => bound.right)),
            top: Math.min(...bounds.map((bound) => bound.top)),
            bottom: Math.max(...bounds.map((bound) => bound.bottom))
          }
        ]
      : [];
    mask = getContentMask(container.getBoundingClientRect(), copyBounds);
    wake();
  }
  const observe = () => {
    resizeObserver.disconnect();
    resizeObserver.observe(container);
    scope
      .querySelectorAll<HTMLElement>(selector)
      .forEach((target) => resizeObserver.observe(target));
    measure();
  };
  const mutationObserver = new MutationObserver(observe);
  mutationObserver.observe(scope, { childList: true, subtree: true, characterData: true });
  document.fonts?.addEventListener('loadingdone', measure);
  observe();
  return {
    read: () => mask,
    dispose() {
      stopped = true;
      resizeObserver.disconnect();
      mutationObserver.disconnect();
      document.fonts?.removeEventListener('loadingdone', measure);
    }
  };
}
