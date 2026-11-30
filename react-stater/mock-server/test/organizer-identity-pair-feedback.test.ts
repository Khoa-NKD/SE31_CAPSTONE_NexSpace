import { strict as assert } from 'node:assert';
import { test } from 'node:test';
import { identityPairFeedback } from '../../src/features/organizer-lifecycle/api/identity-pair-feedback.ts';

const mismatch = 'The representative name must match the full name on the identity card.';
const differentCards =
  "These identity photos have different identity numbers. Keep one photo and upload the matching side of the same person's card.";
const sameSide =
  'Both identity photos show the same side. Keep one photo and choose the other side.';

test('name mismatch never offers keep-photo, including the reported single-photo case', () => {
  const photo = { side: 'ID_CARD_FRONT' as const, error: mismatch };
  assert.deepEqual(identityPairFeedback([photo], 1), { issue: 'name', canKeepPhoto: false });
  assert.deepEqual(identityPairFeedback([photo, { side: 'ID_CARD_BACK', error: mismatch }], 2), {
    issue: 'name',
    canKeepPhoto: false
  });
});

test('only conflicting two-photo pairs offer keep-photo', () => {
  for (const error of [sameSide, differentCards]) {
    assert.deepEqual(
      identityPairFeedback(
        [
          { side: null, error },
          { side: null, error }
        ],
        2
      ),
      { issue: 'pair', canKeepPhoto: true }
    );
    assert.equal(identityPairFeedback([{ side: null, error }], 1).canKeepPhoto, false);
  }
  assert.equal(
    identityPairFeedback(
      [
        { side: 'ID_CARD_FRONT', error: null },
        { side: 'ID_CARD_FRONT', error: null }
      ],
      2
    ).canKeepPhoto,
    true
  );
});

test('unreadable images, server failures and a valid pair do not offer keep-photo', () => {
  for (const error of [
    'Could not read the full name on the identity card. Upload a clearer front photo.',
    'Identity photo checking is temporarily unavailable. Try again.'
  ]) {
    assert.deepEqual(
      identityPairFeedback(
        [
          { side: null, error },
          { side: null, error }
        ],
        2
      ),
      { issue: 'image', canKeepPhoto: false }
    );
  }
  assert.equal(
    identityPairFeedback(
      [
        { side: 'ID_CARD_FRONT', error: null },
        { side: 'ID_CARD_BACK', error: null }
      ],
      2
    ).canKeepPhoto,
    false
  );
});
