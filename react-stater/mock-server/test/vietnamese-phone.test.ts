import assert from 'node:assert/strict';
import { test } from 'node:test';
import { isVietnamesePhone } from '../../src/lib/vietnamese-phone.ts';

test('Vietnamese contact numbers accept valid domestic and +84 mobile/landline formats', () => {
  for (const value of ['0901234567', '+84901234567', ' 0901234567 ', '090 123 4567', '+84 90 123 4567',
    '0321234567', '0522234567', '0559123456', '0561234567', '0701234567', '0761234567',
    '0811234567', '0896123456', '0991123456', '02431234567', '02831234567', '02363888888', '+842363888888']) {
    assert.equal(isVietnamesePhone(value), true, value);
  }
});

test('random digits, wrong prefixes, lengths, foreign codes and malformed formatting are rejected', () => {
  for (const value of ['', '0000000000', '1111111111', '1234567890', '01234567890', '090123456',
    '09012345678', '+840901234567', '84901234567', '+1901234567', '0501234567', '0711234567',
    '0891123456', '0992123456', '02011234567', '090ABC4567', '090--1234567', '090..1234567',
    '0901234567#1', '0901234567\n123', '０９０１２３４５６７', '+84+901234567', '0912345678<script>']) {
    assert.equal(isVietnamesePhone(value), false, value);
  }
});
