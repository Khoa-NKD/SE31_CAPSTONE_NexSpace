import type { PerspectiveCamera } from 'three';

export const WORKSPACE_ASSETS = {
  desk: { id: 'office-desk', file: 'model.glb' },
  chair: { id: 'office-chair', file: 'model.glb' },
  plant: { id: 'potted_plant_02', file: 'potted_plant_02_1k.gltf' },
  cabinet: { id: 'white-kitchen-wall-cabinet', file: 'model.glb' },
  ceilingLight: { id: 'modern_ceiling_lamp_01', file: 'modern_ceiling_lamp_01_1k.gltf' }
} as const;

export function alignWorkspaceCamera(
  camera: PerspectiveCamera,
  frame: {
    eye: [number, number, number];
    aspect: number;
    depth: number;
  }
) {
  const [x, y, z] = frame.eye;
  const distance = -z;
  const near = 0.05;
  camera.position.set(x, y, distance);
  camera.near = near;
  camera.far = frame.depth + distance + 1;
  camera.projectionMatrix.makePerspective(
    ((-frame.aspect / 2 - x) * near) / distance,
    ((frame.aspect / 2 - x) * near) / distance,
    ((0.5 - y) * near) / distance,
    ((-0.5 - y) * near) / distance,
    near,
    camera.far
  );
  camera.projectionMatrixInverse.copy(camera.projectionMatrix).invert();
  camera.updateMatrixWorld();
}

export interface WorkspaceItem {
  asset: keyof typeof WORKSPACE_ASSETS;
  position: [number, number];
  /** Maximum dimensions after rotation; model proportions are preserved. */
  fit: [number, number, number];
  rotation: number;
  anchor: 'floor' | 'ceiling';
}

/** Balanced workstations frame a clear central aisle and stay below the hero title. */
export function buildRealWorkspaceLayout(
  layout: number,
  aspect: number,
  depth: number
): WorkspaceItem[] {
  const variant = ((layout % 3) + 3) % 3;
  const unit = Math.min(aspect / 1.6, depth / 2.8, 1);
  const items: WorkspaceItem[] = [];
  const add = (
    asset: WorkspaceItem['asset'],
    x: number,
    z: number,
    fit: [number, number, number],
    rotation = Math.PI,
    anchor: WorkspaceItem['anchor'] = 'floor'
  ) => {
    return (
      items.push({
        asset,
        position: [x, z],
        fit: fit.map((size) => size * unit) as WorkspaceItem['fit'],
        rotation,
        anchor
      }) - 1
    );
  };
  const left = -aspect * 0.36;
  const right = aspect * 0.36;
  const pod = (x: number, z: number, rotation = Math.PI) => {
    const angle = rotation - Math.PI;
    add('desk', x, z, [0.4, 0.34, 0.3], rotation);
    add(
      'chair',
      x - Math.sin(angle) * 0.24 * unit,
      z - Math.cos(angle) * 0.24 * unit,
      [0.23, 0.32, 0.23],
      angle
    );
  };
  const z = depth * [0.18, 0.23, 0.28][variant];
  const angle = [0, 0.18, -0.28][variant];
  pod(left, z, Math.PI + angle);
  pod(right, z, Math.PI - angle);
  for (const side of [-1, 1]) {
    add('cabinet', side * aspect * 0.39, depth * 0.45, [0.28, 0.3, 0.22]);
    add('plant', side * aspect * 0.41, depth * [0.1, 0.11, 0.12][variant], [0.2, 0.36, 0.2]);
    add('ceilingLight', side * aspect * 0.36, depth * 0.16, [0.19, 0.11, 0.19], 0, 'ceiling');
  }
  return items;
}
