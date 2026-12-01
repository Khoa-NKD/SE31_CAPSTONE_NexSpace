export const WORKSPACE_LAYOUT_COUNT = 3;

export interface WorkspaceScanFrame {
  intro: boolean;
  introProgress: number;
  sweep: number;
  waiting: boolean;
  scanPosition: number;
  direction: number;
  elapsed: number;
  delay: number;
  depth: number;
}

/** Reveal follows the real scan plane; complete scenes stay visible until the next sweep. */
export function getWorkspaceScanState(frame: WorkspaceScanFrame) {
  const introducing = frame.intro && frame.introProgress < 1;
  const visible = introducing || frame.intro || frame.sweep > 0;
  const fading = frame.waiting && frame.delay > 0.15;
  const fade = fading
    ? Math.min(1, Math.max(0, (frame.delay - frame.elapsed) / Math.min(0.4, frame.delay)))
    : 1;
  return {
    layout:
      (frame.sweep + (frame.intro ? 0 : -1) + WORKSPACE_LAYOUT_COUNT) % WORKSPACE_LAYOUT_COUNT,
    direction: introducing ? 1 : frame.direction,
    reveal: frame.waiting ? (frame.direction > 0 ? frame.depth + 1 : -1) : frame.scanPosition,
    opacity: visible ? fade : 0
  };
}
