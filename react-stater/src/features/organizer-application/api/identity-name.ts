const normalize = (name: string) =>
  name.normalize('NFC').replace(/[\s\p{Z}]+/gu, ' ').trim().toUpperCase();
const fold = (name: string) => normalize(name).normalize('NFD').replace(/\p{M}/gu, '').replace(/Đ/g, 'D');
export const identityAccentEvidenceRequired =
  'The back MRZ has no accents. Add the matching front photo or a readable QR to verify the entered accents.';
const letters = (name: string) => Array.from(normalize(name).normalize('NFD').matchAll(/[^\p{M}]\p{M}*/gu), ([part]) => part);

/** Missing marks are allowed. Every supplied mark must exist on the same letter in the card name. */
function suppliedMarksMatch(entered: string, recognized: string) {
  if (!/^\p{L}/u.test(normalize(entered))) return false;
  const reference = letters(recognized);
  return letters(entered).every((part, index) => {
    const target = reference[index];
    if (!target) return false;
    if (part.startsWith('Đ') && !target.startsWith('Đ')) return false;
    const marks = Array.from(part).slice(1);
    return new Set(marks).size === marks.length && marks.every((mark) => target.includes(mark));
  });
}

/** Photo checks and upload guards share these rules; MRZ alone cannot establish Vietnamese accents. */
export function identityNameError(
  entered: string | undefined,
  recognized: string | null | undefined,
  source: 'printed' | 'mrz' = 'printed'
) {
  if (!entered || !normalize(entered)) return null;
  if (recognized === null && source === 'printed') return null;
  if (!recognized?.trim()) return source === 'mrz'
    ? 'Could not read the full name in the back MRZ. Upload a clearer back photo.'
    : 'Could not read the full name on the identity card. Upload a clearer front photo.';
  const mismatch = source === 'mrz'
    ? 'The representative name must match the full name in the back MRZ.'
    : 'The representative name must match the full name on the identity card.';
  if (fold(entered) !== fold(recognized)) return mismatch;
  if (source === 'mrz' && normalize(recognized) === fold(recognized) && normalize(entered) !== fold(entered))
    return identityAccentEvidenceRequired;
  return suppliedMarksMatch(entered, recognized) ? null : mismatch;
}
