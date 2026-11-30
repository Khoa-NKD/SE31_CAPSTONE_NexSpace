import test from 'node:test';
import assert from 'node:assert/strict';
import type { CustomerFloor, MapResource } from '../components/detail/public-floor-map.tsx';
import {
  EMPTY_CUSTOMER_FLOORS,
  buildSeatSignInRedirectUrl,
  extractScheduleDateInput,
  findDefaultSeatFloor,
  findInitialResourceMatch,
  getLoadedFloors,
  resolveActiveFloorId
} from './seats-state.ts';

function makeResource(id: number): MapResource {
  return {
    id,
    code: `DESK-${id}`,
    name: `Desk ${id}`,
    category: 'DESK',
    posX: 0,
    posY: 0,
    width: 48,
    height: 48,
    rotation: 0,
    state: 'AVAILABLE',
    selectable: true
  };
}

function makeFloor(id: number, resourceIds: number[]): CustomerFloor {
  return {
    id,
    floorNumber: id,
    name: `Floor ${id}`,
    canvasWidth: 800,
    canvasHeight: 600,
    resources: resourceIds.map(makeResource),
    zones: []
  } as unknown as CustomerFloor;
}

test('getLoadedFloors returns a referentially stable array across pending renders', () => {
  const firstPending = getLoadedFloors(undefined);
  const secondPending = getLoadedFloors(undefined);
  assert.equal(firstPending, EMPTY_CUSTOMER_FLOORS);
  assert.equal(firstPending, secondPending);

  const floors = [makeFloor(1, [27])];
  assert.equal(getLoadedFloors(floors), floors);
});

test('findInitialResourceMatch locates post-login redirect or chatbot target seat across floors', () => {
  const floors = [makeFloor(1, []), makeFloor(2, [27, 28])];
  assert.equal(findInitialResourceMatch(EMPTY_CUSTOMER_FLOORS, 27), null);
  assert.equal(findInitialResourceMatch(floors, undefined), null);

  const matched = findInitialResourceMatch(floors, 27);
  assert.ok(matched);
  assert.equal(matched.floorId, 2);
  assert.equal(matched.resource.id, 27);
});

test('findDefaultSeatFloor prefers the first populated floor and falls back cleanly', () => {
  assert.equal(findDefaultSeatFloor(EMPTY_CUSTOMER_FLOORS), undefined);

  const emptyFirst = [makeFloor(1, []), makeFloor(2, [10])];
  assert.equal(findDefaultSeatFloor(emptyFirst)?.id, 2);

  const allEmpty = [makeFloor(1, []), makeFloor(2, [])];
  assert.equal(findDefaultSeatFloor(allEmpty)?.id, 1);
});

test('resolveActiveFloorId honors manual choice, URL floorId, matched seat floor, then default', () => {
  assert.equal(
    resolveActiveFloorId({
      manualFloorId: 3,
      initialFloorId: 1,
      matchedFloorId: 2,
      defaultFloorId: 1
    }),
    3
  );
  assert.equal(
    resolveActiveFloorId({ initialFloorId: 1, matchedFloorId: 2, defaultFloorId: 3 }),
    1
  );
  assert.equal(resolveActiveFloorId({ matchedFloorId: 2, defaultFloorId: 3 }), 2);
  assert.equal(resolveActiveFloorId({ defaultFloorId: 3 }), 3);
});

test('extractScheduleDateInput preserves explicit date and falls back to startTime date for chatbot links', () => {
  assert.equal(extractScheduleDateInput('01/12/2026', '2026-12-01T09:00:00'), '01/12/2026');
  assert.equal(extractScheduleDateInput(undefined, '2026-12-01T09:00:00'), '2026-12-01');
  assert.equal(extractScheduleDateInput(undefined, undefined), undefined);
});

test('buildSeatSignInRedirectUrl preserves full selection state for post-login redirect', () => {
  const url = buildSeatSignInRedirectUrl({
    workspaceId: 1,
    dateLabel: '01/12/2026',
    startTime: '2026-12-01T09:00:00',
    endTime: '2026-12-01T13:00:00',
    floorId: 1,
    resourceId: 27,
    priceType: 'HOURLY',
    viewMode: 'map'
  });
  assert.equal(
    url,
    '/workspaces/seats?workspaceId=1&date=01%2F12%2F2026&startTime=2026-12-01T09%3A00%3A00&endTime=2026-12-01T13%3A00%3A00&floorId=1&resourceId=27'
  );

  const dailyListUrl = buildSeatSignInRedirectUrl({
    workspaceId: 2,
    dateLabel: '02/12/2026',
    startTime: '2026-12-02T08:00:00',
    endTime: '2026-12-02T18:00:00',
    resourceId: 5,
    priceType: 'DAILY',
    viewMode: 'list'
  });
  assert.equal(
    dailyListUrl,
    '/workspaces/seats?workspaceId=2&date=02%2F12%2F2026&startTime=2026-12-02T08%3A00%3A00&endTime=2026-12-02T18%3A00%3A00&resourceId=5&priceType=DAILY&view=list'
  );
});
