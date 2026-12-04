export const vietnamesePhoneMessage = 'Enter a valid Vietnamese mobile or landline number (0… or +84…).';

// Ordinary mobile/fixed-line ranges, checked against Google's VN numbering metadata on 2026-12-04.
// https://github.com/google/libphonenumber/blob/master/resources/PhoneNumberMetadata.xml
const nationalNumber = /^0(?:(?:3\d|7[06-9]|5[1689]|8[1-8]|9[0-8])\d{7}|(?:52[238]|559|89[6-9]|99[013-9])\d{6}|2(?:0[3-9]|1[0-689]|2[0-25-9]|[38][2-9]|4[2-8]|5[124-9]|6[0-39]|7[0-7]|9[0-4679])\d{7})$/;

/** Validate numbering structure, not whether a subscriber owns or can receive calls at this number. */
export function isVietnamesePhone(value: string) {
  const input = value.trim();
  if (input.length > 20 || !/^(?:\+84[ .-]?|0)[0-9]+(?:[ .-][0-9]+)*$/.test(input)) return false;
  const compact = input.replace(/[ .-]/g, '').replace(/^\+84/, '0');
  return nationalNumber.test(compact);
}
