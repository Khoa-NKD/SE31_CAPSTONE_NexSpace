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

test('missing accents are accepted but contradictory supplied accents are rejected before upload', () => {
  for (const name of ['Nguyen Huy Vu', 'Nguyên Huy Vu', 'Nguyen Huy Vũ', 'nguyễn HUY vũ'.normalize('NFD')]) {
    assert.equal(identityNameError(name, 'NGUYỄN HUY VŨ'), null, name);
  }
  for (const name of ['Nguyễn Huy Vủ', 'Nguyển Huy Vũ', 'Nguyễn Húy Vũ', 'Nguyễn Huy Vụ']) {
    assert.match(identityNameError(name, 'NGUYỄN HUY VŨ') ?? '', /must match/, name);
    assert.equal(identityNameError('Nguyễn Huy Vũ', 'NGUYỄN HUY VŨ'), null);
  }
});

test('an unaccented MRZ cannot certify supplied accents without front or QR evidence', () => {
  assert.equal(identityNameError('Nguyen Huy Vu', 'NGUYEN HUY VU', 'mrz'), null);
  assert.match(identityNameError('Nguyễn Huy Vủ', 'NGUYEN HUY VU', 'mrz') ?? '', /front.*QR/);
  assert.equal(identityNameError('Nguyễn Huy Vũ', 'NGUYỄN HUY VŨ', 'mrz'), null);
  assert.match(identityNameError('Nguyễn Huy Vủ', 'NGUYỄN HUY VŨ', 'mrz') ?? '', /must match/);
});

test('a back-only selection checks the complete MRZ name and rechecks edited input', () => {
  const recognized = 'MAI DANG HUY';
  assert.match(identityNameError('Phan Trần Anh Thư', recognized, 'mrz') ?? '', /must match/);
  assert.equal(identityNameError('Mai Dang Huy', recognized, 'mrz'), null);
  assert.match(identityNameError('Mai Đăng Huy', recognized, 'mrz') ?? '', /front.*QR/);
  assert.match(identityNameError('Mai Đăng Huy Anh', recognized, 'mrz') ?? '', /must match/);
  assert.match(identityNameError('Mai Đăng Huy', null, 'mrz') ?? '', /clearer back photo/);
  assert.equal(identityNameError('Nguyen Van An', 'NGUYỄN VĂN AN', 'printed'), null);
});

test('both card sides accept omitted accents when the authoritative name supplies accent evidence', () => {
  const variants = ['Nguyen Huy Vu', 'Nguyễn Huy Vũ', 'Nguyen Huy Vũ', 'nguyễn\u00a0HUY  vu'.normalize('NFD')];
  for (const source of ['printed', 'mrz'] as const) {
    for (const entered of variants) {
      assert.equal(identityNameError(entered, 'NGUYỄN HUY VŨ', source), null);
    }
    assert.equal(identityNameError('Dang Thi Anh', 'ĐẶNG THỊ ÁNH', source), null);
    for (const other of ['Nguyen Huy Vung', 'Nguyen Vu Huy', 'Nguyen Huy', 'Nguyen Huy Vu An', 'Nguyen Huy V0']) {
      assert.match(identityNameError(other, 'NGUYỄN HUY VŨ', source) ?? '', /must match/);
    }
  }
});

test('every Vietnamese tone and vowel shape must agree on its original letter', () => {
  for (const last of ['Vù', 'Vú', 'Vủ', 'Vụ', 'Vư', 'Vữ', 'Vũu'])
    assert.match(identityNameError(`Nguyen Huy ${last}`, 'NGUYỄN HUY VŨ') ?? '', /must match/, last);
  assert.equal(identityNameError('Dang Thi Anh', 'ĐẶNG THỊ ÁNH'), null);
  assert.match(identityNameError('Đan Thi Anh', 'DAN THỊ ÁNH') ?? '', /must match/);
  for (const bad of ['Nguyen Vu Huy', 'Nguyen Huy', 'Nguyen Huy Vu An', 'Nguyen Huy V0', 'Nguyen Huy Vũ!', 'Nguyen\u200b Huy Vu', '\u0303Nguyen Huy Vu', 'Nguyen Huy Vu\u0303\u0303'])
    assert.match(identityNameError(bad, 'NGUYỄN HUY VŨ') ?? '', /must match/, bad);
});
