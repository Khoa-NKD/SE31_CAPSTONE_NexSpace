import type { CustomerFloor, MapResource } from '../components/detail/public-floor-map';

/**
 * Shared stable empty floor list used while floor-map data is pending,
 * preventing fresh `[]` array allocations across renders.
 */
export const EMPTY_CUSTOMER_FLOORS: CustomerFloor[] = [];

export function getLoadedFloors(apiFloors?: CustomerFloor[]): CustomerFloor[] {
  return apiFloors ?? EMPTY_CUSTOMER_FLOORS;
}

export function findInitialResourceMatch(
  floors: CustomerFloor[],
  initialResourceId?: number
): { resource: MapResource; floorId: number } | null {
  if (!initialResourceId || floors.length === 0) return null;
  for (const fl of floors) {
    const found = fl.resources?.find((r) => r.id === initialResourceId);
    if (found) {
      return { resource: found, floorId: fl.id };
    }
  }
  return null;
}

export function findDefaultSeatFloor(floors: CustomerFloor[]): CustomerFloor | undefined {
  if (floors.length === 0) return undefined;
  return floors.find((floor) => floor.resources.length > 0) ?? floors[0];
}

export function resolveActiveFloorId({
  manualFloorId,
  initialFloorId,
  matchedFloorId,
  defaultFloorId
}: {
  manualFloorId?: number;
  initialFloorId?: number;
  matchedFloorId?: number;
  defaultFloorId?: number;
}): number | undefined {
  return manualFloorId ?? initialFloorId ?? matchedFloorId ?? defaultFloorId;
}

export function extractScheduleDateInput(date?: string, startTime?: string): string | undefined {
  return date || startTime?.split('T')[0];
}

export function buildSeatSignInRedirectUrl({
  workspaceId,
  dateLabel,
  startTime,
  endTime,
  floorId,
  resourceId,
  priceType,
  viewMode
}: {
  workspaceId?: number;
  dateLabel: string;
  startTime: string;
  endTime: string;
  floorId?: number;
  resourceId: number;
  priceType: 'HOURLY' | 'DAILY';
  viewMode: 'map' | 'list';
}): string {
  return `/workspaces/seats?workspaceId=${workspaceId}&date=${encodeURIComponent(dateLabel)}&startTime=${encodeURIComponent(startTime)}&endTime=${encodeURIComponent(endTime)}${floorId ? `&floorId=${floorId}` : ''}&resourceId=${resourceId}${priceType === 'DAILY' ? '&priceType=DAILY' : ''}${viewMode === 'list' ? '&view=list' : ''}`;
}
