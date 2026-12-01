import { Group, SpotLight, Vector3, type Object3D } from 'three';

/** Local fixtures share the furniture's world transform and scan reveal, including their shadows. */
export function createWorkspaceLighting() {
  const group = new Group();
  const fixtures: { light: SpotLight; kind: 'ceiling' | 'desk'; base: number }[] = [];
  let lightMode = false;
  const theme = (light: boolean) => {
    lightMode = light;
    for (const fixture of fixtures) {
      fixture.base = fixture.kind === 'desk' ? (light ? 0.008 : 0.014) : light ? 0.2 : 0.42;
      fixture.light.color.setHex(light ? 0xfff1dc : 0xffe2b5);
    }
  };
  const add = (kind: 'ceiling' | 'desk', position: Vector3, target: Vector3, scale = 1) => {
    const desk = kind === 'desk';
    const light = new SpotLight(
      0xffe2b5,
      0,
      desk ? scale * 1.4 : 2.5,
      Math.PI / (desk ? 3.8 : 3.2),
      0.8,
      2
    );
    light.position.copy(position);
    light.target.position.copy(target);
    light.castShadow = true;
    light.shadow.mapSize.setScalar(desk ? 512 : 1024);
    light.shadow.camera.near = desk ? Math.max(0.003, scale * 0.015) : 0.03;
    light.shadow.bias = -0.00008;
    light.shadow.normalBias = desk ? 0.0004 : 0.001;
    light.shadow.radius = desk ? 2.5 : 3.5;
    light.shadow.intensity = 0.8;
    group.add(light, light.target);
    fixtures.push({ light, kind, base: 0 });
    theme(lightMode);
    return light;
  };
  const clear = () => {
    fixtures.forEach(({ light }) => light.shadow.dispose());
    fixtures.length = 0;
    group.clear();
  };
  return {
    group,
    addCeiling(position: Vector3) {
      return add('ceiling', position, new Vector3(position.x, -0.5, position.z));
    },
    addDesk(model: Object3D, scale: number) {
      // Verified lamp opening and tabletop coordinates in the pinned office-desk v2 model.
      const position = model.localToWorld(new Vector3(-0.49, 1.12, -0.15));
      const target = model.localToWorld(new Vector3(-0.49, 0.74, -0.15));
      return add('desk', position, target, scale);
    },
    theme,
    update(reveal: number, direction: number, opacity: number) {
      for (const { light, base } of fixtures) {
        const passed = (reveal + light.position.z) * direction;
        const t = Math.max(0, Math.min(1, (passed + 0.025) / 0.06));
        light.intensity = base * t * t * (3 - 2 * t) * opacity;
      }
    },
    clear,
    dispose: clear
  };
}
