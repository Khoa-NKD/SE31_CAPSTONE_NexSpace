import test from 'node:test';
import assert from 'node:assert/strict';
import { buildResourceTree } from '../../src/features/organizer-resources/utils/resource-tree.ts';
import type {
  FloorOption,
  ResourceDetail,
  RoomOption
} from '../../src/features/organizer-resources/api/resources.ts';

const resource = (
  id: number,
  category: 'ROOM' | 'DESK',
  parentRoomId: number | null = null,
  floorPlanId = 10
) =>
  Object.freeze({
    id,
    workspaceId: 1,
    category,
    parentRoomId,
    floorPlanId,
    name: `Resource ${id}`,
    status: 'DISABLED',
    revision: `revision-${id}`,
    effectivePricePerHour: '10000',
    currency: 'VND'
  }) as ResourceDetail;

test('seats are nested under the explicit room even when the server returns the seats first', () => {
  const room = resource(100, 'ROOM');
  const first = resource(1, 'DESK', 100),
    second = resource(2, 'DESK', 100);
  const result = buildResourceTree([first, room, second]);
  assert.equal(result.length, 1);
  assert.equal(result[0].room, room);
  assert.deepEqual(result[0].seats, [first, second]);
});

test('open-area seats and different rooms stay in separate groups without changing resource records', () => {
  const rows = Object.freeze([
    resource(1, 'DESK'),
    resource(2, 'DESK', 100),
    resource(100, 'ROOM'),
    resource(101, 'ROOM'),
    resource(3, 'DESK', 101)
  ]);
  const groups = buildResourceTree(rows);
  assert.deepEqual(
    groups.map((group) => group.kind),
    ['room', 'room', 'open']
  );
  const flattened = groups.flatMap((group) => [
    ...(group.room ? [group.room] : []),
    ...group.seats
  ]);
  assert.deepEqual(
    flattened.map((item) => item.id).sort((a, b) => a - b),
    rows.map((item) => item.id).sort((a, b) => a - b)
  );
  for (const row of rows) {
    assert.equal(
      flattened.find((item) => item.id === row.id),
      row
    );
    assert.equal(row.status, 'DISABLED');
    assert.equal(row.effectivePricePerHour, '10000');
    assert.equal(row.revision, `revision-${row.id}`);
  }
});

test('a room missing from the filtered page provides context only, never a fabricated editable row', () => {
  const seat = resource(1, 'DESK', 100);
  const context = {
    id: 100,
    name: 'Room A',
    code: 'ROOM-A',
    floorPlanId: 10,
    status: 'ACTIVE',
    capacity: 8
  } as RoomOption;
  const [group] = buildResourceTree([seat], [context]);
  assert.equal(group.room, undefined);
  assert.equal(group.contextRoom, context);
  assert.deepEqual(group.seats, [seat]);
});

test('missing room metadata never drops a matching seat or groups it with open-area seats', () => {
  const seat = resource(1, 'DESK', 999);
  const [group] = buildResourceTree([seat]);
  assert.equal(group.kind, 'room');
  assert.equal(group.roomId, 999);
  assert.equal(group.contextRoom, undefined);
  assert.deepEqual(group.seats, [seat]);
});

test('floors follow their physical floor numbers and a cross-floor parent is never inferred', () => {
  const room = resource(100, 'ROOM', null, 10);
  const seat = resource(1, 'DESK', 100, 20);
  const floors = [
    { id: 20, floorNumber: 1 },
    { id: 10, floorNumber: 2 }
  ] as FloorOption[];
  const rooms = [{ id: 100, floorPlanId: 10 }] as RoomOption[];
  const groups = buildResourceTree([room, seat], rooms, floors);
  assert.deepEqual(
    groups.map((group) => group.floorPlanId),
    [20, 10]
  );
  assert.equal(groups[0].room, undefined);
  assert.equal(groups[0].contextRoom, undefined);
  assert.equal(groups[0].seats[0], seat);
  assert.equal(groups[1].room, room);
  assert.deepEqual(groups[1].seats, []);
});

test('room-only filters and empty pages do not invent seats or groups', () => {
  const [room] = buildResourceTree([resource(100, 'ROOM')]);
  assert.equal(room.kind, 'room');
  assert.deepEqual(room.seats, []);
  assert.deepEqual(buildResourceTree([]), []);
});
