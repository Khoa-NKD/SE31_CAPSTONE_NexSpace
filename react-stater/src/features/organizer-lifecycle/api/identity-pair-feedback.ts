const nameMismatch = 'The representative name must match the full name on the identity card.';
const sameSide =
  'Both identity photos show the same side. Keep one photo and choose the other side.';
const differentCards =
  "These identity photos have different identity numbers. Keep one photo and upload the matching side of the same person's card.";
const differentNames = 'The full names on the two identity photos do not match. Upload matching sides of the same card.';

interface PhotoCheck {
  side: 'ID_CARD_FRONT' | 'ID_CARD_BACK' | null;
  error: string | null;
}

/** Keeping a photo resolves a conflicting pair, never a name mismatch or unreadable single image. */
export function identityPairFeedback(items: readonly PhotoCheck[], photoCount: number) {
  const errors = items.flatMap((item) => (item.error ? [item.error] : []));
  const hasNameMismatch = errors.includes(nameMismatch) || errors.includes('The representative name must match the full name in the back MRZ.');
  const duplicateSides =
    items.length === 2 &&
    items.every((item) => item.side !== null) &&
    items[0].side === items[1].side;
  const pairConflict =
    duplicateSides || errors.some((error) => error === sameSide || error === differentCards || error === differentNames);
  const onlyPairErrors = errors.every((error) => error === sameSide || error === differentCards || error === differentNames);
  return {
    issue: hasNameMismatch ? 'name' : pairConflict && onlyPairErrors ? 'pair' : 'image',
    canKeepPhoto: photoCount === 2 && items.length === 2 && pairConflict && onlyPairErrors
  } as const;
}
