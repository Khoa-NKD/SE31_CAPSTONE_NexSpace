import { strict as assert } from 'node:assert';
import { test } from 'node:test';
import { identityNameError } from '../../src/features/organizer-application/api/identity-name.ts';

test('both entry orders preserve exact names while normalizing case, whitespace and Unicode', () => {
  assert.equal(identityNameError('', 'NGUYỄN VĂN AN'), null);
  assert.equal(identityNameError('nguyễn\u00a0văn  an'.normalize('NFD'), 'NGUYỄN VĂN AN'), null);
  assert.match(identityNameError('Nguyễn Văn Anh', 'NGUYỄN VĂN AN') ?? '', /must match/);
  assert.match(identityNameError('Nguyen Van An', 'NGUYỄN VĂN AN') ?? '', /must match/);
  assert.equal(identityNameError('Nguyễn Văn An', null), null); // Back-only upload cannot identify the name yet.
  assert.match(identityNameError('Nguyễn Văn An', undefined) ?? '', /clearer front photo/);
});

test('changing an already checked input revalidates immediately without another OCR request', () => {
  const recognized = 'TRẦN THỊ BÍCH';
  assert.equal(identityNameError('Trần Thị Bích', recognized), null);
  assert.match(identityNameError('Trần Thị Bình', recognized) ?? '', /must match/);
  assert.equal(identityNameError('TRẦN THỊ BÍCH', recognized), null);
});

test('a back-only selection checks the complete MRZ name and rechecks edited input', () => {
  const recognized = 'MAI DANG HUY';
  assert.match(identityNameError('Phan Trần Anh Thư', recognized, 'mrz') ?? '', /must match/);
  assert.equal(identityNameError('Mai Đăng Huy', recognized, 'mrz'), null);
  assert.match(identityNameError('Mai Đăng Huy Anh', recognized, 'mrz') ?? '', /must match/);
  assert.match(identityNameError('Mai Đăng Huy', null, 'mrz') ?? '', /clearer back photo/);
  assert.match(identityNameError('Nguyen Van An', 'NGUYỄN VĂN AN', 'printed') ?? '', /must match/);
});
