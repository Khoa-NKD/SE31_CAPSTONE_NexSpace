import { test } from 'node:test';
import assert from 'node:assert/strict';
import { floorLinkProblem, wholeFloorAllocation } from '../../src/features/organizer-resources/utils/building-allocation.ts';

const floor = {
  id: 7,
  name: 'Floor 2',
  floorNumber: 2,
  revision: 'current',
  width: 1200,
  height: 900,
  realWidthM: 20,
  realLengthM: 15,
  occupants: []
};

test('the allocation request uses the floor boundary and origin', () => {
  assert.deepEqual(wholeFloorAllocation(floor), {
    buildingFloorId: 7, name: 'Floor 2', x: 0, y: 0, width: 1200, height: 900
  });
  assert.equal(floorLinkProblem(floor, 1), null);
});

test('a legacy allocation prevents linking another layout to the same physical floor', () => {
  const occupied = { ...floor, occupants: [{
    floorPlanId: 10, workspaceId: 1, workspaceName: 'Workspace', layoutName: 'Old layout',
    status: 'PUBLISHED' as const, x: 0, y: 0, width: 600, height: 900
  }] };
  assert.equal(floorLinkProblem(occupied, 1), 'duplicate');
  assert.equal(floorLinkProblem(occupied, 2), 'occupied');
});

test('an invalid physical floor cannot be linked', () => {
  assert.equal(floorLinkProblem({ ...floor, width: NaN }, 1), 'bounds');
  assert.equal(floorLinkProblem({ ...floor, height: 0 }, 1), 'bounds');
});
