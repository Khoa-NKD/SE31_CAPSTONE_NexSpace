import assert from 'node:assert/strict';
import test from 'node:test';
import {
  nextGeneratedResourceIdentity,
  generatedResourceCodeFromKey
} from '../../src/features/organizer-resources/utils/generated-resource-names.ts';
import { aiDesignPreview } from '../../src/features/organizer-resources/utils/ai-design-preview.ts';
import { pasteCanvasSelection } from '../../src/features/organizer-resources/utils/canvas-selection.ts';
import type {
  FloorLayout,
  ResourceOptions
} from '../../src/features/organizer-resources/api/resources.ts';
import type { AiProposal } from '../../src/features/organizer-resources/api/floor-design.ts';

test('seats and rooms have separate padded sequences and no provider/copy suffix', () => {
  const existing = [
    { code: 'seat-009', name: 'Manual name' },
    { code: 'CUSTOM', name: 'Ghế 010' }
  ];
  assert.deepEqual(nextGeneratedResourceIdentity('DESK', existing), {
    code: 'SEAT-011',
    name: 'Ghế 011'
  });
  assert.deepEqual(nextGeneratedResourceIdentity('ROOM', existing), {
    code: 'ROOM-001',
    name: 'Phòng 001'
  });
  assert.deepEqual(
    nextGeneratedResourceIdentity('DESK', [{ code: 'SEAT-999', name: 'Old AI seat (copy)' }]),
    { code: 'SEAT-1000', name: 'Ghế 1000' }
  );
  assert.equal(existing[0].name, 'Manual name');
  assert.equal(generatedResourceCodeFromKey('n_ROOM-002'), 'ROOM-002');
  assert.equal(generatedResourceCodeFromKey('n_ai_room'), undefined);
});

const layout: FloorLayout = {
  floor: { id: 7, floorNumber: 1, name: 'Floor 1', status: 'DRAFT', revision: 'rev' },
  width: 1600,
  height: 1200,
  editableLayout: true,
  decorations: [],
  resources: [
    {
      id: 1,
      code: 'ROOM-001',
      name: 'Custom manual room',
      category: 'ROOM',
      posX: 100,
      posY: 100,
      width: 240,
      height: 180,
      rotation: 0,
      capacity: 6,
      status: 'DRAFT',
      revision: 'room'
    },
    {
      id: 2,
      code: 'SEAT-009',
      name: 'Custom manual seat',
      category: 'DESK',
      parentRoomId: 1,
      posX: 150,
      posY: 150,
      width: 36,
      height: 30,
      rotation: 0,
      capacity: 1,
      status: 'DRAFT',
      revision: 'seat'
    }
  ]
};

test('copying a room with its seats uses the same convention and remaps parents', () => {
  const clipboard = { scene: layout, keys: ['resource:1'] };
  const first = pasteCanvasSelection(layout, clipboard, 'vi');
  assert.ok(first, 'the copied room and its seat must fit together');
  const room = first.resources.find((item) => item.category === 'ROOM')!;
  const seat = first.resources.find((item) => item.category === 'DESK')!;
  assert.equal(room.code, 'ROOM-002');
  assert.equal(room.name, 'Phòng 002');
  assert.equal(seat.code, 'SEAT-010');
  assert.equal(seat.name, 'Ghế 010');
  assert.equal(seat.parentRoomId, room.id);
  assert.deepEqual(
    layout.resources.map((item) => item.name),
    ['Custom manual room', 'Custom manual seat']
  );
  const second = pasteCanvasSelection(first.layout, clipboard, 'en');
  assert.ok(second, 'the repeated copy must fit without changing the originals');
  assert.equal(second.resources.find((item) => item.category === 'ROOM')!.code, 'ROOM-003');
  assert.equal(second.resources.find((item) => item.category === 'DESK')!.code, 'SEAT-011');
  assert.equal(new Set(second.layout.resources.map((item) => item.code)).size, 6);
});

test('AI preview uses server-issued codes, even when archived reservations are not visible', () => {
  const proposal = {
    design: {
      resources: [
        {
          key: 'n_SEAT-015',
          id: null,
          resourceTypeId: 1,
          name: 'Ghế 015',
          parentKey: 'n_ROOM-003',
          posX: 550,
          posY: 150,
          width: 36,
          height: 30,
          rotation: 0
        },
        {
          key: 'n_ROOM-003',
          id: null,
          resourceTypeId: 2,
          name: 'Phòng 003',
          parentKey: null,
          posX: 500,
          posY: 100,
          width: 240,
          height: 180,
          rotation: 0
        }
      ],
      removeResourceIds: [],
      decorations: []
    }
  } as unknown as AiProposal;
  const options = {
    types: [
      { id: 1, category: 'DESK' },
      { id: 2, category: 'ROOM' }
    ]
  } as ResourceOptions;
  const preview = aiDesignPreview(layout, proposal, options);
  const seat = preview.resources.find((item) => item.code === 'SEAT-015')!;
  const room = preview.resources.find((item) => item.code === 'ROOM-003')!;
  assert.equal(seat.parentRoomId, room.id);
  assert.equal(seat.name, 'Ghế 015');
  assert.equal(room.name, 'Phòng 003');
  assert.deepEqual(
    preview.resources.filter((item) => item.id > 0),
    layout.resources
  );
});

test('legacy AI drafts get readable preview codes without AI or random IDs', () => {
  const proposal = {
    design: {
      resources: [
        {
          key: 'n_legacy_1',
          id: null,
          resourceTypeId: 1,
          name: 'Seat',
          parentKey: null,
          posX: 500,
          posY: 500,
          width: 36,
          height: 30,
          rotation: 0
        },
        {
          key: 'n_legacy_2',
          id: null,
          resourceTypeId: 1,
          name: 'Seat',
          parentKey: null,
          posX: 600,
          posY: 500,
          width: 36,
          height: 30,
          rotation: 0
        }
      ],
      removeResourceIds: [],
      decorations: []
    }
  } as unknown as AiProposal;
  const preview = aiDesignPreview(layout, proposal, {
    types: [{ id: 1, category: 'DESK' }]
  } as ResourceOptions);
  assert.deepEqual(
    preview.resources.filter((item) => item.id < 0).map((item) => item.code),
    ['SEAT-010', 'SEAT-011']
  );
});
