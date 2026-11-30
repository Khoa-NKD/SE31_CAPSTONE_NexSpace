Vietnamese OCR model, bundled for consistent Local and deployed name recognition.
Upstream: https://github.com/tesseract-ocr/tessdata_best
Revision: e12c65a915945e4c28e237a9b52bc4a8f39a0cec
Model: vie.traineddata
SHA-256: b6b49293d95d0b6dbd8780174627e82c75be957b6f4ed9862155540d6b00bb45
License: Apache-2.0 (see LICENSE)

Supported identity-card QR payloads are decoded locally using ZXing. Their number
must match the printed number, and their full name must match the printed name's
letters before QR diacritics can resolve an OCR accent error. The front number
must still match the back's validated MRZ number. QR decoding is not proof of
document authenticity and does not replace administrative document review.

Without a readable supported QR, names are read from a server-located labelled region using Vietnamese only, with
bounded luminance variants that suppress the card's patterned background. Two
identical accented readings are required.
No name dictionary is used to replace or guess the applicant's name. Existing
front/back and identity-number checks remain in place. Unclear results fail with
a readable-photo request rather than accepting an accent-insensitive match.
The model is extracted from the application classpath at runtime; no startup
download or external OCR service receives identity-card images.
