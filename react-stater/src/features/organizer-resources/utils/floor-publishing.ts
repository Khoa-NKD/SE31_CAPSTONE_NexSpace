import type { FloorLayout } from '../api/resources';

export function floorNeedsPublication(layout: FloorLayout): boolean {
  return layout.floor.status !== 'PUBLISHED' || layout.draftChanges === true;
}

export function savedFloorDimensions(layout: FloorLayout) {
  const width = Number(layout.width ?? layout.floor.location?.width);
  const height = Number(layout.height ?? layout.floor.location?.height);
  return Number.isFinite(width) && width > 0 && Number.isFinite(height) && height > 0
    ? { width, height }
    : null;
}
