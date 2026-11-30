import type { FloorOption, ResourceDetail, RoomOption } from '../api/resources';

export interface ResourceTreeGroup {
  key: string;
  kind: 'room' | 'open';
  floorPlanId: number;
  roomId?: number;
  room?: ResourceDetail;
  contextRoom?: RoomOption;
  seats: ResourceDetail[];
}

/** Group only the current result page; room options provide context, never synthetic editable records. */
export function buildResourceTree(
  resources: readonly ResourceDetail[],
  rooms: readonly RoomOption[] = [],
  floors: readonly FloorOption[] = []
): ResourceTreeGroup[] {
  const groups = new Map<string, ResourceTreeGroup>();
  const roomOptions = new Map(rooms.map((room) => [room.id, room]));
  const floorNumbers = new Map(floors.map((floor) => [floor.id, floor.floorNumber]));
  for (const resource of resources) {
    const roomId =
      resource.category === 'ROOM' ? resource.id : (resource.parentRoomId ?? undefined);
    const key = `${resource.workspaceId}-${resource.floorPlanId}-${roomId == null ? 'open' : `room-${roomId}`}`;
    let group = groups.get(key);
    if (!group) {
      const context = roomId == null ? undefined : roomOptions.get(roomId);
      group = {
        key,
        kind: roomId == null ? 'open' : 'room',
        floorPlanId: resource.floorPlanId,
        roomId,
        contextRoom: context?.floorPlanId === resource.floorPlanId ? context : undefined,
        seats: []
      };
      groups.set(key, group);
    }
    if (resource.category === 'ROOM') group.room = resource;
    else group.seats.push(resource);
  }
  // oxlint-disable-next-line unicorn/no-array-sort -- Only this new presentation array is sorted; API records stay untouched.
  return [...groups.values()].sort(
    (a, b) =>
      (floorNumbers.get(a.floorPlanId) ?? a.floorPlanId) -
        (floorNumbers.get(b.floorPlanId) ?? b.floorPlanId) ||
      (a.kind === b.kind ? 0 : a.kind === 'room' ? -1 : 1)
  );
}
