import {
  ACESFilmicToneMapping,
  Box3,
  DirectionalLight,
  Group,
  HemisphereLight,
  Material,
  Mesh,
  MeshDepthMaterial,
  MeshStandardMaterial,
  PCFShadowMap,
  PerspectiveCamera,
  PMREMGenerator,
  RGBADepthPacking,
  Scene,
  SRGBColorSpace,
  Texture,
  Vector2,
  Vector3,
  WebGLRenderer,
  type BufferGeometry,
  type Object3D
} from 'three';
import { GLTFLoader } from 'three/addons/loaders/GLTFLoader.js';
import { KTX2Loader } from 'three/addons/loaders/KTX2Loader.js';
import { MeshoptDecoder } from 'three/addons/libs/meshopt_decoder.module.js';
import { RoomEnvironment } from 'three/addons/environments/RoomEnvironment.js';
import type { ContentMask } from './grid-scan-content-mask';
import { createWorkspaceRoom } from './grid-scan-room';
import { createWorkspaceLighting } from './grid-scan-lighting';
import {
  alignWorkspaceCamera,
  buildRealWorkspaceLayout,
  WORKSPACE_ASSETS
} from './grid-scan-workspace-layouts';

export interface WorkspaceDrawFrame {
  width: number;
  height: number;
  aspect: number;
  depth: number;
  gridCell: [number, number, number];
  eye: [number, number, number];
  scanColor: number[];
  scanPosition: number;
  scanAlpha: number;
  layout: number;
  reveal: number;
  direction: number;
  opacity: number;
  contentMask?: ContentMask;
  lightMode: boolean;
}
const DECLARATIONS = `
varying vec3 vWorkspaceWorld;
uniform float workspaceReveal;
uniform float workspaceDirection;
uniform float workspaceOpacity;
uniform float workspaceScan;
uniform float workspaceScanAlpha;
uniform float workspaceDepth;
uniform vec3 workspaceScanColor;
uniform vec2 workspaceResolution;
uniform vec4 workspaceContentRects[4];
uniform int workspaceContentCount;
uniform vec2 workspaceFeather;
`;
const REVEAL = `
  float workspacePassed = (workspaceReveal + vWorkspaceWorld.z) * workspaceDirection;
  float workspaceVisible = smoothstep(-0.025, 0.035, workspacePassed) * workspaceOpacity;
  if (workspaceVisible < 0.005) discard;
`;
const FINISH = `
  ${REVEAL}
  vec2 workspaceUv = gl_FragCoord.xy / workspaceResolution;
  float hologram = 0.0;
  for (int i = 0; i < 4; i++) {
    if (i >= workspaceContentCount) break;
    vec4 bounds = workspaceContentRects[i];
    vec2 outside = max(max(bounds.xy - workspaceUv, workspaceUv - bounds.zw), vec2(0.0));
    hologram = max(hologram, 1.0 - smoothstep(0.0, 1.0, length(outside / workspaceFeather)));
  }
  float scanPulse = exp(-pow((vWorkspaceWorld.z + workspaceScan) / 0.045, 2.0)) * workspaceScanAlpha;
  float scanRim = pow(1.0 - max(dot(normalize(normal), normalize(vViewPosition)), 0.0), 2.5);
  outgoingLight += workspaceScanColor * scanPulse * scanRim * 0.75 * mix(1.0, 0.2, hologram);
  float distant = smoothstep(workspaceDepth * 0.45, workspaceDepth, -vWorkspaceWorld.z) * 0.09;
  outgoingLight = mix(outgoingLight, vec3(0.035, 0.045, 0.075), distant);
  float luminance = dot(outgoingLight, vec3(0.2126, 0.7152, 0.0722));
  vec3 hologramColor = mix(vec3(luminance), workspaceScanColor * max(0.12, luminance), 0.5);
  outgoingLight = mix(outgoingLight, hologramColor, hologram * 0.8);
  diffuseColor.a *= workspaceVisible * mix(1.0, 0.065, hologram);
`;

/** Local PBR models use the same off-axis camera and scan plane as the grid room. */
export function createWorkspaceRenderer(
  canvas: HTMLCanvasElement,
  context: WebGL2RenderingContext,
  wake: () => void
) {
  let renderer: WebGLRenderer;
  try {
    renderer = new WebGLRenderer({
      canvas,
      context,
      alpha: true,
      antialias: true,
      powerPreference: 'high-performance'
    });
  } catch {
    return null;
  }
  renderer.setClearColor(0x000000, 0);
  renderer.autoClear = false;
  renderer.setSize(canvas.width, canvas.height, false);
  renderer.outputColorSpace = SRGBColorSpace;
  renderer.toneMapping = ACESFilmicToneMapping;
  renderer.toneMappingExposure = 1.15;
  renderer.shadowMap.enabled = true;
  renderer.shadowMap.type = PCFShadowMap;
  renderer.shadowMap.autoUpdate = false;
  const scene = new Scene();
  const camera = new PerspectiveCamera();
  const room = new Group();
  room.scale.z = -1;
  scene.add(room);
  const environmentScene = new RoomEnvironment();
  const pmrem = new PMREMGenerator(renderer);
  const environment = pmrem.fromScene(environmentScene, 0.03);
  scene.environment = environment.texture;
  scene.environmentIntensity = 0.65;
  environmentScene.dispose();
  pmrem.dispose();
  const ambientLight = new HemisphereLight(0xe7efff, 0x263044, 1.15);
  scene.add(ambientLight);
  const keyLight = new DirectionalLight(0xfff2df, 3);
  keyLight.position.set(-1.2, 2.2, 1.2);
  keyLight.castShadow = false;
  scene.add(keyLight, keyLight.target);
  const fillLight = new DirectionalLight(0x95b8ff, 0.7);
  fillLight.position.set(2, 0.8, -1);
  scene.add(fillLight);
  const uniforms = {
    workspaceReveal: { value: 0 },
    workspaceDirection: { value: 1 },
    workspaceOpacity: { value: 0 },
    workspaceScan: { value: 0 },
    workspaceScanAlpha: { value: 0 },
    workspaceDepth: { value: 3 },
    workspaceAspect: { value: 1 },
    workspaceRoomLight: { value: 0 },
    workspaceGridCell: { value: new Vector3(0.125, 0.125, 0.125) },
    workspaceScanColor: { value: new Vector3() },
    workspaceResolution: { value: new Vector2(1, 1) },
    workspaceContentRects: { value: new Float32Array(16) },
    workspaceContentCount: { value: 0 },
    workspaceFeather: { value: new Vector2(1, 1) }
  };
  const architecture = createWorkspaceRoom(uniforms);
  scene.add(architecture.group);
  const fixtureLighting = createWorkspaceLighting();
  scene.add(fixtureLighting.group);
  let themeKey: boolean | undefined;
  const templates = new Map<string, Group>();
  const geometries = new Set<BufferGeometry>();
  const materials = new Set<Material>();
  const textures = new Set<Texture>();
  const depths = new Map<Material, MeshDepthMaterial>();
  const lampBulbs = new Set<MeshStandardMaterial>();
  let stopped = false,
    ready = false;
  let layoutKey = '',
    shadowStep = '';
  let preparedLayout = '',
    preparationVersion = 0;
  let bufferWidth = canvas.width,
    bufferHeight = canvas.height;
  const patch = (material: Material, depth = false) => {
    material.customProgramCacheKey = () => `nexspace-workspace-${depth ? 'depth' : 'pbr'}-v1`;
    material.onBeforeCompile = (shader) => {
      Object.assign(shader.uniforms, uniforms);
      shader.vertexShader = `varying vec3 vWorkspaceWorld;\n${shader.vertexShader}`.replace(
        '#include <project_vertex>',
        '#include <project_vertex>\nvWorkspaceWorld = (modelMatrix * vec4(transformed, 1.0)).xyz;'
      );
      shader.fragmentShader = DECLARATIONS + shader.fragmentShader;
      shader.fragmentShader = depth
        ? shader.fragmentShader.replace(
            '#include <alphatest_fragment>',
            `#include <alphatest_fragment>\n${REVEAL}`
          )
        : shader.fragmentShader.replace(
            '#include <opaque_fragment>',
            `${FINISH}\n#include <opaque_fragment>`
          );
    };
  };
  const collect = (object: Object3D) =>
    object.traverse((child) => {
      if (!(child instanceof Mesh)) return;
      geometries.add(child.geometry);
      const list = Array.isArray(child.material) ? child.material : [child.material];
      for (const material of list) {
        if (materials.has(material)) continue;
        materials.add(material);
        for (const value of Object.values(material)) {
          if (value instanceof Texture) {
            textures.add(value);
            value.anisotropy = Math.min(8, renderer.capabilities.getMaxAnisotropy());
          }
        }
        if (!(material instanceof MeshStandardMaterial)) continue;
        if (material.name === 'modern_ceiling_globe') lampBulbs.add(material);
        material.transparent = true;
        material.depthWrite = true;
        patch(material);
        const depthMaterial = new MeshDepthMaterial({
          depthPacking: RGBADepthPacking,
          map: material.map,
          alphaMap: material.alphaMap,
          alphaTest: material.alphaTest,
          side: material.side
        });
        patch(depthMaterial, true);
        depths.set(material, depthMaterial);
      }
    });
  const disposeAssets = () => {
    geometries.forEach((geometry) => geometry.dispose());
    materials.forEach((material) => material.dispose());
    depths.forEach((material) => material.dispose());
    textures.forEach((texture) => {
      texture.dispose();
      const image = texture.source.data;
      if (typeof ImageBitmap !== 'undefined' && image instanceof ImageBitmap) image.close();
    });
    geometries.clear();
    materials.clear();
    textures.clear();
    depths.clear();
    lampBulbs.clear();
  };
  const loader = new GLTFLoader();
  const textureLoader = new KTX2Loader()
    .setTranscoderPath(`${import.meta.env.BASE_URL}models/workspace/decoders/basis/`)
    .setWorkerLimit(2)
    .detectSupport(renderer);
  loader.setKTX2Loader(textureLoader).setMeshoptDecoder(MeshoptDecoder);
  Promise.all(
    Object.values(WORKSPACE_ASSETS).map(async (asset) => {
      const gltf = await loader.loadAsync(
        `${import.meta.env.BASE_URL}models/workspace/${asset.id}/${asset.file}`
      );
      collect(gltf.scene);
      if (stopped) {
        disposeAssets();
        return;
      }
      templates.set(asset.id, gltf.scene);
    })
  )
    .then(() => {
      if (stopped) return;
      ready = true;
      wake();
    })
    .catch(() => {
      if (!stopped)
        console.warn('Workspace models could not load; the grid background remains available.');
    });
  return {
    resize(width: number, height: number) {
      bufferWidth = width;
      bufferHeight = height;
      renderer.setSize(width, height, false);
    },
    draw(frame: WorkspaceDrawFrame) {
      if (stopped) return;
      if (bufferWidth !== frame.width || bufferHeight !== frame.height) {
        bufferWidth = frame.width;
        bufferHeight = frame.height;
        renderer.setSize(frame.width, frame.height, false);
      }
      renderer.resetState();
      renderer.setRenderTarget(null);
      renderer.clearDepth();
      // The finished room is present from the first frame, even while furniture downloads.
      const key = `${ready}/${frame.layout}/${frame.aspect}/${frame.depth}`;
      if (key !== layoutKey) {
        layoutKey = key;
        room.clear();
        fixtureLighting.clear();
        const items = ready
          ? buildRealWorkspaceLayout(frame.layout, frame.aspect, frame.depth)
          : [];
        for (const item of items) {
          const template = templates.get(WORKSPACE_ASSETS[item.asset].id);
          if (!template) continue;
          const clone = template.clone(true);
          const bounds = new Box3().setFromObject(clone);
          const center = bounds.getCenter(new Vector3());
          clone.position.sub(new Vector3(center.x, bounds.min.y, center.z));
          const holder = new Group();
          holder.add(clone);
          holder.rotation.y = item.rotation;
          const size = new Box3().setFromObject(holder).getSize(new Vector3());
          const scale = Math.min(item.fit[0] / size.x, item.fit[1] / size.y, item.fit[2] / size.z);
          holder.scale.setScalar(scale);
          const height = size.y * scale;
          const base = item.anchor === 'ceiling' ? 0.5 - height : -0.5;
          holder.position.set(item.position[0], base, item.position[1]);
          room.add(holder);
          if (item.asset === 'ceilingLight') {
            fixtureLighting.addCeiling(
              new Vector3(item.position[0], 0.49 - height, -item.position[1])
            );
          }
          if (item.asset === 'desk') fixtureLighting.addDesk(clone, scale);
          holder.traverse((child) => {
            if (!(child instanceof Mesh)) return;
            child.castShadow = true;
            child.receiveShadow = true;
            child.customDepthMaterial = depths.get(
              Array.isArray(child.material) ? child.material[0] : child.material
            );
          });
        }
        architecture.resize(frame.aspect, frame.depth);
        themeKey = undefined;
        keyLight.target.position.set(0, -0.4, -frame.depth / 2);
        renderer.shadowMap.needsUpdate = true;
      }
      if (themeKey !== frame.lightMode) {
        themeKey = frame.lightMode;
        architecture.theme(frame.lightMode);
        uniforms.workspaceRoomLight.value = frame.lightMode ? 1 : 0;
        renderer.toneMappingExposure = frame.lightMode ? 0.95 : 1.15;
        scene.environmentIntensity = frame.lightMode ? 0.65 : 0.32;
        ambientLight.intensity = frame.lightMode ? 1.1 : 0.6;
        keyLight.intensity = frame.lightMode ? 1.6 : 0.55;
        fillLight.intensity = frame.lightMode ? 0.35 : 0.15;
        keyLight.color.setHex(frame.lightMode ? 0xfff7ee : 0xdde7ff);
        lampBulbs.forEach((material) => {
          material.emissiveIntensity = frame.lightMode ? 0.8 : 1.8;
        });
        fixtureLighting.theme(frame.lightMode);
      }
      alignWorkspaceCamera(camera, frame);
      uniforms.workspaceReveal.value = frame.reveal;
      uniforms.workspaceDirection.value = frame.direction;
      uniforms.workspaceOpacity.value = frame.opacity;
      fixtureLighting.update(frame.reveal, frame.direction, frame.opacity);
      uniforms.workspaceScan.value = frame.scanPosition;
      uniforms.workspaceScanAlpha.value = frame.scanAlpha;
      uniforms.workspaceDepth.value = frame.depth;
      uniforms.workspaceAspect.value = frame.aspect;
      uniforms.workspaceGridCell.value.fromArray(frame.gridCell);
      uniforms.workspaceScanColor.value.fromArray(frame.scanColor);
      uniforms.workspaceResolution.value.set(frame.width, frame.height);
      uniforms.workspaceContentCount.value = frame.contentMask?.count ?? 0;
      if (frame.contentMask) {
        uniforms.workspaceContentRects.value.set(frame.contentMask.rectangles);
        uniforms.workspaceFeather.value.fromArray(frame.contentMask.feather);
      }
      const step = `${frame.layout}/${Math.floor((frame.reveal / frame.depth) * 20)}`;
      if (step !== shadowStep) {
        shadowStep = step;
        renderer.shadowMap.needsUpdate = true;
      }
      if (ready && preparedLayout !== key) {
        preparedLayout = key;
        const version = ++preparationVersion;
        room.visible = false;
        // Compile with the real lights before displaying new furniture on the shared canvas.
        void renderer
          .compileAsync(room, camera, scene)
          .then(() => {
            if (stopped || version !== preparationVersion) return;
            room.visible = true;
            renderer.shadowMap.needsUpdate = true;
            wake();
          })
          .catch(() => {
            if (!stopped)
              console.warn('Workspace shader preparation failed; the room remains available.');
          });
      }
      renderer.render(scene, camera);
    },
    dispose() {
      stopped = true;
      disposeAssets();
      templates.clear();
      environment.dispose();
      architecture.dispose();
      fixtureLighting.dispose();
      textureLoader.dispose();
      renderer.dispose();
    }
  };
}
