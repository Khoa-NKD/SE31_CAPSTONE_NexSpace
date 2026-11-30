const normalize = (name: string) =>
  name
    .normalize('NFC')
    .replace(/[\s\p{Z}]+/gu, ' ')
    .trim()
    .toUpperCase();

/** Printed names retain accents; MRZ names use Latin letters, while both require the complete name. */
export function identityNameError(
  entered: string | undefined,
  recognized: string | null | undefined,
  source: 'printed' | 'mrz' = 'printed'
) {
  if (!entered || !normalize(entered)) return null;
  if (source === 'mrz') {
    if (!recognized) return 'Could not read the full name in the back MRZ. Upload a clearer back photo.';
    const letters = (name: string) => normalize(name).normalize('NFD').replace(/\p{M}/gu, '').replace(/Đ/g, 'D');
    return letters(entered) === letters(recognized)
      ? null
      : 'The representative name must match the full name in the back MRZ.';
  }
  if (recognized === null) return null;
  if (!recognized)
    return 'Could not read the full name on the identity card. Upload a clearer front photo.';
  return normalize(entered) === normalize(recognized)
    ? null
    : 'The representative name must match the full name on the identity card.';
}
