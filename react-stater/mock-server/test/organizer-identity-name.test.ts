import { strict as assert } from 'node:assert';
import { test } from 'node:test';
import { identityNameError } from '../../src/features/organizer-application/api/identity-name.ts';

test('both entry orders compare complete names while normalizing accents, case, whitespace and Unicode', () => {
  assert.equal(identityNameError('', 'NGUYỄN VĂN AN'), null);
  assert.equal(identityNameError('nguyễn\u00a0văn  an'.normalize('NFD'), 'NGUYỄN VĂN AN'), null);
  assert.match(identityNameError('Nguyễn Văn Anh', 'NGUYỄN VĂN AN') ?? '', /must match/);
  assert.equal(identityNameError('Nguyen Van An', 'NGUYỄN VĂN AN'), null);
  assert.equal(identityNameError('Nguyễn Văn An', null), null); // No front-name evidence is available yet.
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
  assert.equal(identityNameError('Nguyen Van An', 'NGUYỄN VĂN AN', 'printed'), null);
});

test('both card sides accept full, partial and absent Vietnamese diacritics in either direction', () => {
  const variants = ['Nguyen Huy Vu', 'Nguyễn Huy Vũ', 'Nguyen Huy Vũ', 'nguyễn\u00a0HUY  vu'.normalize('NFD')];
  for (const source of ['printed', 'mrz'] as const) {
    for (const entered of variants) {
      for (const recognized of variants) {
        assert.equal(identityNameError(entered, recognized, source), null);
      }
    }
    assert.equal(identityNameError('Dang Thi Anh', 'ĐẶNG THỊ ÁNH', source), null);
    for (const other of ['Nguyen Huy Vung', 'Nguyen Vu Huy', 'Nguyen Huy', 'Nguyen Huy Vu An', 'Nguyen Huy V0']) {
      assert.match(identityNameError(other, 'NGUYỄN HUY VŨ', source) ?? '', /must match/);
    }
  }
});
