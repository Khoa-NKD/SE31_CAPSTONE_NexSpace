import { Group, Mesh, MeshStandardMaterial, PlaneGeometry } from 'three';
import { createWorkspaceWallDetails } from './grid-scan-wall-details.ts';

/** A real open-front room uses the exact bounds of the original grid, including its scan coordinates. */
export function createWorkspaceRoom(uniforms: Record<string, { value: unknown }>) {
  const group = new Group();
  const geometry = new PlaneGeometry(1, 1);
  const materials: MeshStandardMaterial[] = [];
  const surface = (axis: number, color: number) => {
    const material = new MeshStandardMaterial({
      color,
      roughness: axis === 0 ? 0.68 : 0.88,
      metalness: 0.02
    });
    material.customProgramCacheKey = () => 'nexspace-room-material-grid-v2';
    material.onBeforeCompile = (shader) => {
      Object.assign(shader.uniforms, uniforms, { roomAxis: { value: axis } });
      shader.vertexShader =
        'varying vec3 vRoomWorld;\n' +
        shader.vertexShader.replace(
          '#include <project_vertex>',
          '#include <project_vertex>\nvRoomWorld = (modelMatrix * vec4(transformed, 1.0)).xyz;'
        );
      shader.fragmentShader =
        `
        varying vec3 vRoomWorld;
        uniform float roomAxis;
        uniform float workspaceAspect;
        uniform float workspaceScan;
        uniform float workspaceScanAlpha;
        uniform float workspaceRoomLight;
        uniform vec3 workspaceScanColor;
        uniform vec3 workspaceGridCell;
        float roomHash(vec2 p) {
          return fract(sin(dot(p, vec2(127.1, 311.7))) * 43758.5453);
        }
        float roomNoise(vec2 p) {
          vec2 cell = floor(p);
          vec2 f = fract(p);
          f = f * f * (3.0 - 2.0 * f);
          return mix(mix(roomHash(cell), roomHash(cell + vec2(1.0, 0.0)), f.x),
            mix(roomHash(cell + vec2(0.0, 1.0)), roomHash(cell + vec2(1.0)), f.x), f.y);
        }
        float roomLine(vec2 uv, vec2 cell) {
          vec2 grid = uv / cell;
          vec2 distanceToLine = abs(fract(grid + 0.5) - 0.5) / max(fwidth(grid), vec2(0.0001));
          return 1.0 - smoothstep(0.35, 1.2, min(distanceToLine.x, distanceToLine.y));
        }
      ` +
        shader.fragmentShader
          .replace(
            '#include <color_fragment>',
            `#include <color_fragment>
        vec3 roomUv = vec3(vRoomWorld.x + workspaceAspect * 0.5, vRoomWorld.y + 0.5, -vRoomWorld.z);
        vec2 surfaceUv = roomAxis < 0.5 ? roomUv.xz : (roomAxis < 1.5 ? roomUv.zy : roomUv.xy);
        float surfaceHeight = 0.0;
        float surfaceGrain = roomNoise(surfaceUv * 145.0);
        if (roomAxis < 0.5 && vRoomWorld.y < 0.0) {
          // Staggered oak boards keep their grain, seams and finish in world space as the camera moves.
          float row = floor(surfaceUv.x / 0.15);
          vec2 plankUv = vec2(surfaceUv.x / 0.15, surfaceUv.y / 0.65 + mod(row, 2.0) * 0.5);
          vec2 edge = min(fract(plankUv), 1.0 - fract(plankUv));
          vec2 aa = max(fwidth(plankUv), vec2(0.001));
          float seam = 1.0 - smoothstep(0.004, 0.004 + max(aa.x, aa.y), min(edge.x, edge.y));
          float boardTone = roomHash(floor(plankUv));
          float grain = roomNoise(surfaceUv * vec2(210.0, 7.0));
          float fibres = sin(surfaceUv.x * 1600.0 + grain * 12.0) *
            (1.0 - smoothstep(0.4, 1.5, fwidth(surfaceUv.x * 1600.0)));
          diffuseColor.rgb *= 0.88 + boardTone * 0.17 + grain * 0.1 + fibres * 0.025;
          diffuseColor.rgb *= 1.0 - seam * 0.32;
          surfaceHeight = (grain * 0.25 + fibres * 0.08 - seam) * 0.00018;
          surfaceGrain = grain;
        } else {
          float plaster = roomNoise(surfaceUv * 85.0);
          diffuseColor.rgb *= 0.97 + plaster * 0.06;
          surfaceHeight = plaster * 0.000025;
          if (roomAxis > 0.5) {
            // Flush wall panels and a slim skirting line add scale without competing with the copy.
            float panel = 1.0 - smoothstep(0.002, 0.002 + fwidth(surfaceUv.x),
              abs(fract(surfaceUv.x / 0.48 + 0.5) - 0.5) * 0.48);
            diffuseColor.rgb *= 1.0 - panel * 0.12;
            float skirting = 1.0 - smoothstep(0.022, 0.024, roomUv.y);
            diffuseColor.rgb = mix(diffuseColor.rgb,
              mix(vec3(0.055, 0.065, 0.085), vec3(0.6, 0.63, 0.67), workspaceRoomLight), skirting);
          }
        }
      `
          )
          .replace(
            '#include <roughnessmap_fragment>',
            '#include <roughnessmap_fragment>\nroughnessFactor = clamp(roughnessFactor + (surfaceGrain - 0.5) * 0.12, 0.35, 1.0);'
          )
          .replace(
            '#include <normal_fragment_maps>',
            `#include <normal_fragment_maps>
        vec3 roomDx = normalize(dFdx(-vViewPosition));
        vec3 roomDy = normalize(dFdy(-vViewPosition));
        vec3 roomR1 = cross(roomDy, normal);
        vec3 roomR2 = cross(normal, roomDx);
        float roomDet = dot(roomDx, roomR1) * faceDirection;
        vec3 roomGradient = sign(roomDet) * (dFdx(surfaceHeight) * roomR1 + dFdy(surfaceHeight) * roomR2);
        normal = normalize(max(abs(roomDet), 0.0001) * normal - roomGradient);
      `
          )
          .replace(
            '#include <opaque_fragment>',
            `
        vec2 roomCell = roomAxis < 0.5 ? workspaceGridCell.xz : (roomAxis < 1.5 ? workspaceGridCell.zy : workspaceGridCell.xy);
        float lines = roomLine(surfaceUv, roomCell);
        float major = roomLine(surfaceUv, roomCell * 4.0);
        float pulse = exp(-pow((vRoomWorld.z + workspaceScan) / 0.05, 2.0)) * workspaceScanAlpha;
        float gridStrength = lines * mix(0.09, 0.2, workspaceRoomLight)
          + major * mix(0.1, 0.26, workspaceRoomLight);
        vec3 draftingColor = mix(vec3(0.25, 0.36, 0.54), vec3(0.06, 0.09, 0.2), workspaceRoomLight);
        outgoingLight = mix(outgoingLight, draftingColor, gridStrength);
        // On bright surfaces the scan needs colored contrast; additive glow alone washes out.
        float scanLine = clamp(pulse * (lines * 0.85 + 0.025), 0.0, 1.0);
        outgoingLight = mix(outgoingLight, vec3(0.12, 0.07, 0.38), scanLine * workspaceRoomLight);
        outgoingLight += workspaceScanColor * (gridStrength * 0.12 + pulse * (lines * 0.7 + 0.035))
          * (1.0 - workspaceRoomLight);
        #include <opaque_fragment>
      `
          );
    };
    materials.push(material);
    const mesh = new Mesh(geometry, material);
    mesh.receiveShadow = true;
    group.add(mesh);
    return mesh;
  };
  const floor = surface(0, 0x343944);
  floor.rotation.x = -Math.PI / 2;
  floor.position.y = -0.5;
  const ceiling = surface(0, 0x202938);
  ceiling.rotation.x = Math.PI / 2;
  ceiling.position.y = 0.5;
  const left = surface(1, 0x1d2735);
  left.rotation.y = Math.PI / 2;
  const right = surface(1, 0x1d2735);
  right.rotation.y = -Math.PI / 2;
  const back = surface(2, 0x151e2d);
  const details = createWorkspaceWallDetails(uniforms);
  group.add(details.group);
  return {
    group,
    resize(aspect: number, depth: number) {
      floor.scale.set(aspect, depth, 1);
      ceiling.scale.set(aspect, depth, 1);
      floor.position.z = ceiling.position.z = -depth / 2;
      left.scale.set(depth, 1, 1);
      right.scale.set(depth, 1, 1);
      left.position.set(-aspect / 2, 0, -depth / 2);
      right.position.set(aspect / 2, 0, -depth / 2);
      back.scale.set(aspect, 1, 1);
      back.position.z = -depth;
      details.resize(aspect, depth);
    },
    theme(light: boolean) {
      const colors = light
        ? [0xa5947c, 0xe8e7e3, 0xd5d9df, 0xd5d9df, 0xc2c9d3]
        : [0x514a40, 0x202938, 0x26303d, 0x26303d, 0x1c2532];
      materials.forEach((material, index) => material.color.setHex(colors[index]));
      details.theme(light);
    },
    dispose() {
      geometry.dispose();
      materials.forEach((material) => material.dispose());
      details.dispose();
    }
  };
}
