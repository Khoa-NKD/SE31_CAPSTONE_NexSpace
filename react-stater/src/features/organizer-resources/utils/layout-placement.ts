import { floorCornerRadius } from './floor-outline.ts';
import type { Category, FloorDecoration, FloorLayout } from '../api/resources';
import { moveWithRoom, placementFits, placementsOverlap, type Placement } from './placement.ts';
import { decorationBelongsToRoom, doorRoomBoundary } from './room-door.ts';

export function layoutGeometry(value: {
  posX: number | null;
  posY: number | null;
  width: number | null;
  height: number | null;
  rotation: number | null;
}): Placement | undefined {
  if (value.posX == null || value.posY == null || !value.width || !value.height) return;
  return {
    x: value.posX,
    y: value.posY,
    width: value.width,
    height: value.height,
    rotation: value.rotation ?? 0
  };
}

/** Spatial containment does not establish a booking parent for furniture. */
export function insideRoom(item: Placement, room: Placement): boolean {
  return placementFits(
    item,
    { width: Number.MAX_SAFE_INTEGER, height: Number.MAX_SAFE_INTEGER },
    room
  );
}

/** Membership follows full rotated containment, never a stale stored parent identifier. */
export function containingRoomId(
  resources: FloorLayout['resources'],
  pose: Placement,
  excludedId?: number
): number | null {
  const rooms = resources
    .filter(
      (room) => room.id !== excludedId && room.category === 'ROOM' && room.status !== 'ARCHIVED'
    )
    .filter((room) => {
      const shape = layoutGeometry(room);
      return shape && insideRoom(pose, shape);
    });
  return rooms.length === 1 ? rooms[0].id : null;
}

export function withSpatialParents(layout: FloorLayout): FloorLayout {
  return {
    ...layout,
    resources: layout.resources.map((item) => {
      const pose = layoutGeometry(item);
      return item.category === 'DESK' && item.status !== 'ARCHIVED' && pose
        ? { ...item, parentRoomId: containingRoomId(layout.resources, pose, item.id) }
        : item;
    })
  };
}

export function previewLayout(
  layout: FloorLayout,
  item: Placement,
  candidate: {
    resourceId?: number;
    parentRoomId?: number;
    category?: Category;
    decoration?: FloorDecoration;
  }
) {
  const old = layout.resources.find((resource) => resource.id === candidate.resourceId);
  const before = old && layoutGeometry(old);
  const movingRoom = candidate.category === 'ROOM' && before;
  const decorations = (layout.decorations ?? [])
    .filter((object) => object.id !== candidate.decoration?.id)
    .map((object) => {
      const shape = layoutGeometry(object)!;
      if (!movingRoom || !decorationBelongsToRoom(object, before, insideRoom)) return object;
      const moved = moveWithRoom(shape, before, item);
      return { ...object, posX: moved.x, posY: moved.y, rotation: moved.rotation };
    });
  if (candidate.decoration)
    decorations.push({
      ...candidate.decoration,
      posX: item.x,
      posY: item.y,
      width: item.width,
      height: item.height,
      rotation: item.rotation
    });
  const resources = layout.resources
    .filter((resource) => resource.id !== candidate.resourceId && resource.status !== 'ARCHIVED')
    .map((resource) => {
      const shape = layoutGeometry(resource);
      return {
        key: `resource:${resource.id}`,
        id: resource.id,
        parentId: resource.parentRoomId,
        room: resource.category === 'ROOM',
        decoration: false,
        door: false,
        label: resource.id < 0 ? resource.name : resource.code,
        shape:
          movingRoom && resource.category === 'DESK' && shape && insideRoom(shape, before)
            ? moveWithRoom(shape, before, item)
            : shape
      };
    });
  if (!candidate.decoration)
    resources.push({
      key: `resource:${candidate.resourceId ?? -1}`,
      id: candidate.resourceId ?? -1,
      parentId: candidate.parentRoomId ?? null,
      room: candidate.category === 'ROOM',
      decoration: false,
      door: false,
      label: old && old.id < 0 ? old.name : (old?.code ?? 'New'),
      shape: item
    });
  for (const resource of resources) {
    if (resource.room || !resource.shape) continue;
    const rooms = resources.filter(
      (room) => room.room && room.shape && insideRoom(resource.shape!, room.shape)
    );
    resource.parentId = rooms.length === 1 ? rooms[0].id : null;
  }
  const shapes = [
    ...resources,
    ...decorations.map((object) => ({
      key: object.id,
      id: -2,
      parentId: null,
      room: false,
      decoration: true,
      door: object.icon === 'DOOR',
      label: object.label,
      shape: layoutGeometry(object)
    }))
  ];
  const collisions = new Set<string>();
  const collisionKeys = new Set<string>();
  const roomEdgeCollisions = new Set<string>();
  let fits = true;
  for (let i = 0; i < shapes.length; i++) {
    const a = shapes[i];
    if (!a.shape) continue;
    if (
      !placementFits(a.shape, {
        width: layout.width ?? 1200,
        height: layout.height ?? 800,
        cornerRadius: floorCornerRadius(
          layout.floor.location,
          layout.width ?? 1200,
          layout.height ?? 800
        )
      })
    )
      fits = false;
    const parent =
      !a.decoration && a.parentId
        ? resources.find((resource) => resource.id === a.parentId)?.shape
        : undefined;
    if (parent && !insideRoom(a.shape, parent)) fits = false;
    // Furniture already inside a room must remain there after a group resize.
    if (movingRoom && a.decoration) {
      const original = layout.decorations?.find((object) => object.id === a.key);
      if (
        original &&
        decorationBelongsToRoom(original, before, insideRoom) &&
        !insideRoom(a.shape, item) &&
        !(a.door && doorRoomBoundary({ icon: 'DOOR' }, a.shape, item))
      )
        fits = false;
    }
    for (let j = i + 1; j < shapes.length; j++) {
      const b = shapes[j];
      if (!b.shape || !placementsOverlap(a.shape, b.shape)) continue;
      const allowed =
        (a.room &&
          (b.decoration || b.parentId === a.id) &&
          (insideRoom(b.shape, a.shape) ||
            (b.door && !!doorRoomBoundary({ icon: 'DOOR' }, b.shape, a.shape)))) ||
        (b.room &&
          (a.decoration || a.parentId === b.id) &&
          (insideRoom(a.shape, b.shape) ||
            (a.door && !!doorRoomBoundary({ icon: 'DOOR' }, a.shape, b.shape))));
      if (!allowed) {
        collisions.add(a.label);
        collisions.add(b.label);
        collisionKeys.add(a.decoration ? `decoration:${a.key}` : a.key);
        collisionKeys.add(b.decoration ? `decoration:${b.key}` : b.key);
        if (!a.decoration && !b.decoration && a.room !== b.room) {
          const crossesEdge = a.room
            ? !insideRoom(b.shape, a.shape)
            : !insideRoom(a.shape, b.shape);
          if (crossesEdge) roomEdgeCollisions.add(a.room ? b.label : a.label);
        }
      }
    }
  }
  return {
    fits,
    collisions,
    collisionKeys,
    roomEdgeCollisions,
    decorations,
    valid: fits && collisions.size === 0
  };
}
