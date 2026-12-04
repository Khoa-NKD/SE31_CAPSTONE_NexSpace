interface ResourceIdentity {
  code: string;
  name: string;
}

const comparable = (value: string) => value.normalize('NFC').trim().toUpperCase();

/** Used only by assistant previews and seat/room copying; manual creation keeps its own rules. */
export function nextGeneratedResourceIdentity(
  category: 'DESK' | 'ROOM' | undefined,
  existing: readonly ResourceIdentity[]
): ResourceIdentity {
  const prefix = category === 'ROOM' ? 'ROOM' : 'SEAT';
  const label = category === 'ROOM' ? 'Phòng' : 'Ghế';
  const pattern = new RegExp(`^${prefix}-(\\d+)$`);
  const codes = new Set(existing.map((item) => comparable(item.code)));
  const names = new Set(existing.map((item) => comparable(item.name)));
  let last = 0n;
  for (const code of codes) {
    const match = code.match(pattern);
    if (match && BigInt(match[1]) > last) last = BigInt(match[1]);
  }
  for (let next = last + 1n; ; next++) {
    const digits = String(next).padStart(3, '0');
    const code = `${prefix}-${digits}`,
      name = `${label} ${digits}`;
    if (code.length > 50)
      throw new Error('The generated resource code exceeds the supported length');
    if (!codes.has(code) && !names.has(comparable(name))) return { code, name };
  }
}

/** Server-issued temporary keys carry the future public code without changing the API shape. */
export function generatedResourceCodeFromKey(key: string) {
  return /^n_((?:SEAT|ROOM)-\d{3,})$/.exec(key)?.[1];
}
