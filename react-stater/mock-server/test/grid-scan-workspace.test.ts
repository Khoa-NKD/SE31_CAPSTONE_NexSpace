import test from 'node:test';
import assert from 'node:assert/strict';
import {
  getWorkspaceScanState,
  WORKSPACE_LAYOUT_COUNT,
  type WorkspaceScanFrame
} from '../../src/components/react-bits/grid-scan-workspace-model.ts';
import {
  buildRealWorkspaceLayout as buildWorkspaceLayout,
  alignWorkspaceCamera,
  WORKSPACE_ASSETS
} from '../../src/components/react-bits/grid-scan-workspace-layouts.ts';
import { getContentMask } from '../../src/components/react-bits/grid-scan-content-mask.ts';
import { PerspectiveCamera, Vector3, Box3, Mesh, MeshStandardMaterial, Group } from 'three';
import { createWorkspaceRoom } from '../../src/components/react-bits/grid-scan-room.ts';
import { createWorkspaceLighting } from '../../src/components/react-bits/grid-scan-lighting.ts';
import { createWorkspaceWallDetails } from '../../src/components/react-bits/grid-scan-wall-details.ts';
import { readFileSync } from 'node:fs';
import { createHash } from 'node:crypto';

const frame = (overrides: Partial<WorkspaceScanFrame> = {}): WorkspaceScanFrame => ({
  intro: true,
  introProgress: 1,
  sweep: 1,
  waiting: false,
  scanPosition: 1.2,
  direction: 1,
  elapsed: 1,
  delay: 4.5,
  depth: 3,
  ...overrides
});

test('three distinct layouts use the bundled real furniture models and remain bounded in size', () => {
  const layouts = Array.from({ length: WORKSPACE_LAYOUT_COUNT }, (_, index) =>
    buildWorkspaceLayout(index, 1.8, 3)
  );
  assert.equal(new Set(layouts.map((parts) => JSON.stringify(parts))).size, WORKSPACE_LAYOUT_COUNT);
  for (const parts of layouts) {
    for (const asset of ['chair', 'plant']) {
      assert.ok(
        parts.some((part) => part.asset === asset),
        `Missing ${asset}`
      );
    }
    assert.ok(
      parts.length < 20,
      'Layouts must remain lightweight enough for an animated background'
    );
  }
});

test('furniture stays inside the same room and above its floor across narrow, wide and shallow viewports', () => {
  for (const aspect of [0.45, 1, 16 / 9, 2.8]) {
    for (const depth of [0.5, 3, 12]) {
      for (let layout = 0; layout < WORKSPACE_LAYOUT_COUNT; layout++) {
        for (const part of buildWorkspaceLayout(layout, aspect, depth)) {
          assert.ok([...part.position, ...part.fit, part.rotation].every(Number.isFinite));
          assert.ok(part.fit.every((value) => value > 0));
          const halfX = part.fit[0] / 2;
          const halfZ = part.fit[2] / 2;
          assert.ok(Math.abs(part.position[0]) + halfX <= aspect / 2 + 1e-8);
          assert.ok(part.fit[1] <= 1);
          assert.ok(part.position[1] - halfZ >= 0);
          assert.ok(part.position[1] + halfZ <= depth);
        }
      }
    }
  }
});

test('layout sequencing is deterministic, advances once per real sweep and wraps without repeating adjacent scenes', () => {
  const sequence = Array.from(
    { length: 7 },
    (_, sweep) => getWorkspaceScanState(frame({ sweep })).layout
  );
  assert.deepEqual(sequence, [0, 1, 2, 0, 1, 2, 0]);
  assert.equal(
    getWorkspaceScanState(frame({ scanPosition: 0.5 })).layout,
    getWorkspaceScanState(frame({ scanPosition: 2.5 })).layout
  );
  assert.deepEqual(
    buildWorkspaceLayout(0, 1.8, 3),
    buildWorkspaceLayout(WORKSPACE_LAYOUT_COUNT, 1.8, 3)
  );
});

test('reveal follows the shared scan plane in both directions and stays complete during the hold', () => {
  for (const direction of [-1, 1]) {
    const scanning = getWorkspaceScanState(frame({ direction }));
    assert.equal(scanning.reveal, 1.2);
    assert.equal(scanning.direction, direction);
    const holding = getWorkspaceScanState(frame({ direction, waiting: true }));
    assert.ok(direction * (holding.reveal - (direction > 0 ? 3 : 0)) > 0);
    assert.equal(holding.opacity, 1);
  }
});

test('intro reveal starts with the first layout and no-intro views stay empty until the first actual sweep', () => {
  const introducing = getWorkspaceScanState(frame({ sweep: 0, introProgress: 0.5 }));
  assert.equal(introducing.layout, 0);
  assert.equal(introducing.direction, 1);
  assert.equal(introducing.opacity, 1);
  const waiting = getWorkspaceScanState(frame({ intro: false, sweep: 0, waiting: true }));
  assert.equal(waiting.opacity, 0);
  assert.equal(getWorkspaceScanState(frame({ intro: false })).layout, 0);
});

test('outgoing scenes fade only at the end of the existing scan delay without an independent timer', () => {
  assert.equal(getWorkspaceScanState(frame({ waiting: true, elapsed: 3 })).opacity, 1);
  const fading = getWorkspaceScanState(frame({ waiting: true, elapsed: 4.3 })).opacity;
  assert.ok(fading > 0 && fading < 1);
  assert.equal(getWorkspaceScanState(frame({ waiting: true, elapsed: 4.5 })).opacity, 0);
  assert.equal(getWorkspaceScanState(frame({ waiting: true, delay: 0, elapsed: 0 })).opacity, 1);
});

test('the real model camera matches Grid Scan projection for centered and pointer-shifted eyes', () => {
  for (const aspect of [0.6, 1.8, 2.8]) {
    for (const eye of [
      [0, 0, -1.25],
      [0.25, -0.16, -1.25],
      [-0.2, 0.12, -1.4]
    ] as [number, number, number][]) {
      const camera = new PerspectiveCamera();
      alignWorkspaceCamera(camera, { aspect, depth: 3, eye });
      for (const point of [
        [-0.25, -0.3, 0.5],
        [0.2, -0.1, 1.8]
      ]) {
        const projected = new Vector3(point[0], point[1], -point[2]).project(camera);
        const factor = -eye[2] / (point[2] - eye[2]);
        const expectedX = ((eye[0] + (point[0] - eye[0]) * factor) * 2) / aspect;
        const expectedY = (eye[1] + (point[1] - eye[1]) * factor) * 2;
        assert.ok(Math.abs(projected.x - expectedX) < 1e-8);
        assert.ok(Math.abs(projected.y - expectedY) < 1e-8);
      }
    }
  }
});

test('hologram masks follow content bounds, invert canvas y, clamp at edges and stay stable on page scroll', () => {
  const base = { left: 10, right: 1010, top: 20, bottom: 520 };
  const content = { left: 210, right: 810, top: 120, bottom: 220 };
  const mask = getContentMask(base, [content]);
  assert.equal(mask.count, 1);
  const expected = [0.194, 0.588, 0.806, 0.812];
  mask.rectangles
    .slice(0, 4)
    .forEach((value, index) => assert.ok(Math.abs(value - expected[index]) < 1e-6));
  const scrolled = (bounds: typeof base) => ({
    ...bounds,
    top: bounds.top - 130,
    bottom: bounds.bottom - 130
  });
  assert.deepEqual(getContentMask(scrolled(base), [scrolled(content)]), mask);
  const clipped = getContentMask(base, [{ left: -50, right: 1500, top: -50, bottom: 700 }]);
  assert.deepEqual([...clipped.rectangles.slice(0, 4)], [0, 0, 1, 1]);
  assert.equal(getContentMask({ ...base, right: 10 }, [content]).count, 0);
});

test('bundled glTF assets and every referenced texture/buffer match their source checksums', () => {
  const root = new URL('../../public/models/workspace/', import.meta.url);
  const manifest = JSON.parse(readFileSync(new URL('manifest.json', root), 'utf8')) as {
    id: string;
    entryPoint: string;
    license: string;
    files: { path: string; bytes: number; sha256: string }[];
  }[];
  assert.deepEqual(
    manifest.map((asset) => asset.id).sort(),
    Object.values(WORKSPACE_ASSETS)
      .map((asset) => asset.id)
      .sort()
  );
  let bytes = 0;
  for (const asset of manifest) {
    assert.equal(asset.license, 'CC0-1.0');
    const modelBytes = readFileSync(new URL(`${asset.id}/${asset.entryPoint}`, root));
    const model = asset.entryPoint.endsWith('.glb')
      ? JSON.parse(modelBytes.subarray(20, 20 + modelBytes.readUInt32LE(12)).toString())
      : JSON.parse(modelBytes.toString());
    const resources = new Set(asset.files.map((file) => file.path));
    for (const resource of [...(model.buffers ?? []), ...(model.images ?? [])]) {
      if (resource.uri && !resource.uri.startsWith('data:')) assert.ok(resources.has(resource.uri));
    }
    for (const file of asset.files) {
      const data = readFileSync(new URL(`${asset.id}/${file.path}`, root));
      assert.equal(data.length, file.bytes);
      assert.equal(createHash('sha256').update(data).digest('hex'), file.sha256);
      bytes += data.length;
    }
  }
  assert.ok(
    bytes < 12 * 1024 * 1024,
    'Decorative assets must not exceed the agreed lightweight 1K set'
  );
});

test('office layouts keep balanced pairs, a clear aisle and no printer', () => {
  assert.equal(WORKSPACE_ASSETS.chair.id, 'office-chair');
  assert.equal(WORKSPACE_ASSETS.desk.id, 'office-desk');
  for (let layout = 0; layout < 3; layout++) {
    const items = buildWorkspaceLayout(layout, 1.8, 3);
    assert.ok(!('printer' in WORKSPACE_ASSETS));
    for (const asset of Object.keys(WORKSPACE_ASSETS)) {
      const pair = items.filter((item) => item.asset === asset);
      assert.equal(pair.length, 2);
      assert.ok(Math.abs(pair[0].position[0] + pair[1].position[0]) < 1e-8);
      assert.equal(pair[0].position[1], pair[1].position[1]);
      for (const item of pair) {
        assert.ok(Math.abs(item.position[0]) - item.fit[0] / 2 >= 1.8 * 0.2);
        if (item.asset === 'ceilingLight') assert.equal(item.anchor, 'ceiling');
      }
    }
  }
});

test('projected furniture stays below the central heading and ceiling lights stay above it', () => {
  for (const aspect of [1, 1.8, 2.8])
    for (const eyeY of [-0.12, 0, 0.12]) {
      const camera = new PerspectiveCamera();
      alignWorkspaceCamera(camera, { aspect, depth: 3, eye: [0, eyeY, -1.25] });
      for (let layout = 0; layout < 3; layout++) {
        for (const item of buildWorkspaceLayout(layout, aspect, 3)) {
          const floor = item.anchor === 'floor';
          const y = floor ? -0.5 + item.fit[1] : 0.5 - item.fit[1];
          const z = item.position[1] + item.fit[2] / 2;
          const projected = new Vector3(item.position[0], y, -z).project(camera);
          const screenY = (1 - projected.y) / 2;
          assert.ok(
            floor ? screenY > 0.52 : screenY < 0.29,
            `${item.asset} enters the heading band`
          );
        }
      }
    }
});

test('physical room boundaries match the scan room and its materials follow light and dark themes', () => {
  const room = createWorkspaceRoom({});
  room.resize(1.8, 3);
  const bounds = new Box3().setFromObject(room.group);
  assert.ok(Math.abs(bounds.min.x + 0.9) < 1e-8);
  assert.ok(Math.abs(bounds.max.x - 0.9) < 1e-8);
  assert.ok(Math.abs(bounds.min.y + 0.5) < 1e-8);
  assert.ok(Math.abs(bounds.max.y - 0.5) < 1e-8);
  assert.ok(Math.abs(bounds.min.z + 3) < 1e-8);
  const floor = room.group.children[0] as Mesh;
  room.theme(true);
  const light = (floor.material as MeshStandardMaterial).color.getHex();
  room.theme(false);
  assert.notEqual((floor.material as MeshStandardMaterial).color.getHex(), light);
  room.dispose();
});

test('compressed furniture has a locally bundled, checksum-verified Basis transcoder', () => {
  const root = new URL('../../public/models/workspace/decoders/basis/', import.meta.url);
  const manifest = JSON.parse(readFileSync(new URL('manifest.json', root), 'utf8'));
  for (const record of manifest.files) {
    const bytes = readFileSync(new URL(record.path, root));
    assert.equal(bytes.length, record.bytes);
    assert.equal(createHash('sha256').update(bytes).digest('hex'), record.sha256);
  }
  assert.equal(readFileSync(new URL('basis_transcoder.wasm', root)).readUInt32LE(0), 0x6d736100);
  assert.match(readFileSync(new URL('LICENSE', root), 'utf8'), /Apache License/);
});

test('desk lights follow a rotated and scaled workstation and illuminate its actual tabletop', () => {
  const room = new Group();
  room.scale.z = -1;
  const holder = new Group();
  holder.position.set(0.4, -0.5, 1.2);
  holder.rotation.y = Math.PI;
  holder.scale.setScalar(0.3);
  const model = new Group();
  model.position.set(-0.1, -0.02, 0.03);
  holder.add(model);
  room.add(holder);
  const lighting = createWorkspaceLighting();
  const lamp = lighting.addDesk(model, 0.3);
  assert.ok(lamp.position.distanceTo(new Vector3(0.577, -0.17, -1.236)) < 1e-8);
  assert.ok(lamp.target.position.distanceTo(new Vector3(0.577, -0.284, -1.236)) < 1e-8);
  assert.ok(lamp.shadow.camera.near < lamp.position.distanceTo(lamp.target.position));
  assert.equal(lamp.castShadow, true);
  lighting.dispose();
});

test('fixture illumination follows the scan in both directions, theme and scene fade', () => {
  const lighting = createWorkspaceLighting();
  const lamp = lighting.addCeiling(new Vector3(0.4, 0.35, -1));
  for (const direction of [-1, 1]) {
    lighting.update(1 - direction * 0.1, direction, 1);
    assert.equal(lamp.intensity, 0);
    lighting.update(1 + direction * 0.1, direction, 1);
    assert.ok(lamp.intensity > 0);
    lighting.update(1 + direction * 0.1, direction, 0);
    assert.equal(lamp.intensity, 0);
  }
  lighting.theme(false);
  lighting.update(2, 1, 1);
  const night = lamp.intensity;
  lighting.theme(true);
  lighting.update(2, 1, 1);
  assert.ok(lamp.intensity > 0 && lamp.intensity < night);
  assert.equal(lamp.castShadow, true);
  assert.equal(lamp.decay, 2);
  lighting.dispose();
  assert.equal(lighting.group.children.length, 0);
});

test('door and switch stay mounted to the requested side walls outside the central title area', () => {
  const details = createWorkspaceWallDetails({});
  for (const aspect of [1.4, 1.8, 2.8]) {
    details.resize(aspect, 3);
    for (const name of ['right-wall-door', 'left-wall-switch']) {
      const feature = details.group.getObjectByName(name)!;
      const bounds = new Box3().setFromObject(feature);
      const right = name === 'right-wall-door';
      assert.ok(right ? bounds.max.x <= aspect / 2 : bounds.min.x >= -aspect / 2);
      assert.ok(right ? bounds.min.x > aspect * 0.4 : bounds.max.x < -aspect * 0.4);
      for (const eyeX of [-0.12, 0, 0.12]) {
        const camera = new PerspectiveCamera();
        alignWorkspaceCamera(camera, { aspect, depth: 3, eye: [eyeX, 0, -1.25] });
        for (const x of [bounds.min.x, bounds.max.x])
          for (const z of [bounds.min.z, bounds.max.z]) {
            const projected = new Vector3(x, bounds.min.y, z).project(camera);
            const screenX = (projected.x + 1) / 2;
            assert.ok(right ? screenX > 0.8 : screenX < 0.2, `${name} enters the title area`);
          }
      }
    }
  }
  details.dispose();
});
