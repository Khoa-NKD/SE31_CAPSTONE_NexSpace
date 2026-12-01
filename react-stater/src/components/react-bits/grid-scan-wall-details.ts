import { BoxGeometry, CylinderGeometry, Group, Mesh, MeshStandardMaterial } from 'three';

/** Wall-mounted details face into the room; their depth never floats away from either side wall. */
export function createWorkspaceWallDetails(uniforms: Record<string, { value: unknown }>) {
  const group = new Group();
  const door = new Group();
  const switchPanel = new Group();
  door.name = 'right-wall-door';
  switchPanel.name = 'left-wall-switch';
  door.rotation.y = -Math.PI / 2;
  switchPanel.rotation.y = Math.PI / 2;
  group.add(door, switchPanel);
  const boxGeometry = new BoxGeometry(1, 1, 1);
  const cylinderGeometry = new CylinderGeometry(1, 1, 1, 20);
  const material = (color: number, roughness = 0.5, metalness = 0, wood = false) => {
    const result = new MeshStandardMaterial({ color, roughness, metalness });
    result.customProgramCacheKey = () => `nexspace-wall-detail-${wood}`;
    result.onBeforeCompile = (shader) => {
      Object.assign(shader.uniforms, uniforms);
      shader.vertexShader =
        'varying vec3 vDetailWorld;\nvarying vec3 vDetailLocal;\n' +
        shader.vertexShader.replace(
          '#include <project_vertex>',
          '#include <project_vertex>\nvDetailWorld = (modelMatrix * vec4(transformed, 1.0)).xyz;\nvDetailLocal = position;'
        );
      shader.fragmentShader =
        `varying vec3 vDetailWorld;
        varying vec3 vDetailLocal;
        uniform float workspaceScan;
        uniform float workspaceScanAlpha;
        uniform vec3 workspaceScanColor;
      ` + shader.fragmentShader;
      if (wood)
        shader.fragmentShader = shader.fragmentShader.replace(
          '#include <color_fragment>',
          `#include <color_fragment>
        float grain = sin(vDetailLocal.x * 390.0 + sin(vDetailLocal.y * 14.0) * 2.0);
        diffuseColor.rgb *= 0.97 + grain * 0.035;
      `
        );
      shader.fragmentShader = shader.fragmentShader.replace(
        '#include <opaque_fragment>',
        `float pulse = exp(-pow((vDetailWorld.z + workspaceScan) / 0.05, 2.0)) * workspaceScanAlpha;
        float rim = pow(1.0 - max(dot(normalize(normal), normalize(vViewPosition)), 0.0), 2.5);
        outgoingLight += workspaceScanColor * pulse * rim * 0.15;
        #include <opaque_fragment>`
      );
    };
    return result;
  };
  const wood = material(0x5d4433, 0.55, 0, true);
  const trim = material(0x26313d, 0.65);
  const metal = material(0x9ca6b0, 0.26, 0.85);
  const gap = material(0x080d14, 0.9);
  const plastic = material(0xe1e4e8, 0.36);
  const rocker = material(0xf2f3f4, 0.3);
  const indicator = material(0x81bbae, 0.3);
  indicator.emissive.setHex(0x538b7c);
  indicator.emissiveIntensity = 0.3;
  const materials = [wood, trim, metal, gap, plastic, rocker, indicator];
  const box = (
    parent: Group,
    surface: MeshStandardMaterial,
    size: [number, number, number],
    position: [number, number, number]
  ) => {
    const mesh = new Mesh(boxGeometry, surface);
    mesh.scale.set(...size);
    mesh.position.set(...position);
    mesh.castShadow = mesh.receiveShadow = true;
    parent.add(mesh);
    return mesh;
  };
  const cylinder = (
    radius: number,
    height: number,
    position: [number, number, number],
    horizontal = false
  ) => {
    const mesh = new Mesh(cylinderGeometry, metal);
    mesh.scale.set(radius, height, radius);
    mesh.position.set(...position);
    if (horizontal) mesh.rotation.z = Math.PI / 2;
    mesh.castShadow = mesh.receiveShadow = true;
    door.add(mesh);
    return mesh;
  };
  // Closed oak leaf with a recessed reveal, architrave, threshold and brushed-metal hardware.
  box(door, gap, [0.326, 0.78, 0.006], [0, 0.39, 0.004]);
  box(door, wood, [0.298, 0.756, 0.014], [0, 0.388, 0.015]);
  for (const x of [-0.167, 0.167]) box(door, trim, [0.018, 0.79, 0.032], [x, 0.395, 0.016]);
  box(door, trim, [0.352, 0.02, 0.032], [0, 0.79, 0.016]);
  box(door, metal, [0.318, 0.006, 0.036], [0, 0.003, 0.02]);
  for (const y of [0.16, 0.4, 0.66]) {
    box(door, metal, [0.018, 0.036, 0.004], [-0.142, y, 0.025]);
    cylinder(0.003, 0.04, [-0.153, y, 0.026]);
  }
  const rose = cylinder(0.012, 0.004, [0.112, 0.4, 0.026]);
  rose.rotation.x = Math.PI / 2;
  const stem = cylinder(0.004, 0.02, [0.112, 0.4, 0.038]);
  stem.rotation.x = Math.PI / 2;
  cylinder(0.0035, 0.062, [0.085, 0.4, 0.048], true);
  box(door, metal, [0.016, 0.03, 0.003], [0.112, 0.352, 0.026]);
  box(door, gap, [0.003, 0.012, 0.002], [0.112, 0.352, 0.028]);
  // A flush two-gang switch is mounted at normal hand height, with a fine surrounding shadow gap.
  box(switchPanel, gap, [0.057, 0.083, 0.003], [0, 0, 0.002]);
  box(switchPanel, plastic, [0.054, 0.08, 0.007], [0, 0, 0.006]);
  for (const y of [-0.018, 0.018]) {
    const button = box(switchPanel, rocker, [0.04, 0.032, 0.004], [0, y, 0.011]);
    button.rotation.x = -0.035;
  }
  box(switchPanel, indicator, [0.009, 0.0015, 0.001], [0, 0.023, 0.014]);
  return {
    group,
    resize(aspect: number, depth: number) {
      const scale = Math.min(1, depth / 0.6);
      door.scale.setScalar(scale);
      door.position.set(aspect / 2 - 0.001, -0.5, -Math.min(0.25, depth / 2));
      switchPanel.position.set(-aspect / 2 + 0.001, -0.06, -Math.min(0.32, depth / 2));
    },
    theme(light: boolean) {
      wood.color.setHex(light ? 0x87684b : 0x5d4433);
      trim.color.setHex(light ? 0xd9d8d3 : 0x26313d);
      plastic.color.setHex(light ? 0xe1e4e8 : 0x68727e);
      rocker.color.setHex(light ? 0xf2f3f4 : 0x8994a0);
    },
    dispose() {
      boxGeometry.dispose();
      cylinderGeometry.dispose();
      materials.forEach((surface) => surface.dispose());
    }
  };
}
