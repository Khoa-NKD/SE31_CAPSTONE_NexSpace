import type { AllocationInput, PhysicalFloor } from '../api/buildings';

/** Adapt the physical floor to the existing allocation request format. */
export function wholeFloorAllocation(floor: PhysicalFloor, name = floor.name): AllocationInput {
  return { buildingFloorId: floor.id, x: 0, y: 0, width: floor.width, height: floor.height, name };
}
export function floorLinkProblem(
  floor: Pick<PhysicalFloor, 'width' | 'height' | 'occupants'>,
  workspaceId: number
): 'bounds' | 'duplicate' | 'occupied' | null {
  if (![floor.width, floor.height].every((size) => Number.isFinite(size) && size > 0)) return 'bounds';
  if (floor.occupants.some((occupant) => occupant.workspaceId === workspaceId)) return 'duplicate';
  return floor.occupants.length ? 'occupied' : null;
}
