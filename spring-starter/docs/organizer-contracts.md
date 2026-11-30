# Organizer OTP agreements across machines

The deployable template `NEXSPACE-OTP-2` uses administrator approval followed by the applicant's authenticated account, consent/authority confirmation, and a single-use email OTP. New agreements use a VAT 8% example: service VND 100,000 plus VAT VND 8,000 gives a bill of VND 108,000; a 10% platform share is VND 10,800 and the organizer remainder is VND 97,200. This wording does not change payment calculations or existing agreement snapshots. It does not simulate a certificate-based digital signature or invent a representative's handwriting. Original PDFs, SHA-256 hashes and signed receipts remain immutable. Existing owner/admin authorization, expiry, resend limits, failed-attempt limits and transaction safeguards remain in effect.

## Email copies and reading acknowledgement

Once the administrator approves the application, the after-commit review email includes the exact issued PDF plus a sign-in link to read and sign. Successful signing sends a second email with the signed PDF receipt. Private PDF bytes are captured inside the transaction and delivered after commit; no public file URL or arbitrary client recipient is accepted. Existing asynchronous email delivery reports failures in redacted server logs; unit tests verify MIME attachment bytes, but SMTP delivery still needs verification on the configured server.

Flyway V34 adds `read_confirmed_by`, `read_confirmed_at` and `read_confirmed_hash` to `organizer_contract`. The frontend enables consent only after reaching the bottom of the current agreement, then calls `POST /api/organizer/contract/read-confirmation` with `{contractId, contentHash, readToEnd: true, consent: true}` before requesting OTP. The server binds the acknowledgement to the authenticated applicant and exact PDF hash and requires it for OTP issuance and signing. This records the applicant's explicit declaration, not proof of human attention. Signed-agreement retries remain idempotent. Existing signed PDFs and role activation are unchanged; pending agreements must acknowledge reading before their next code.

## Required server configuration

The bundled `organizer-deployment-defaults.properties` enables the managed agreement for non-Local profiles, including `prod`, `production` and `staging`. It contains the platform identity supplied by the operator. No separate template upload or Local demo switch is needed. `local` alone retains its existing demo behavior; enabling `prod` or `production` alongside `local` still selects the managed agreement.

The following environment variables or equivalent `app.organizer.contract.*` properties override the bundled values when deploying for another operator:

```text
ORGANIZER_CONTRACT_ENABLED=true
ORGANIZER_CONTRACT_PLATFORM_LEGAL_NAME=305 NEXSPACE
ORGANIZER_CONTRACT_PLATFORM_TAX_ID=<operator tax identifier>
ORGANIZER_CONTRACT_PLATFORM_ADDRESS=Ngũ Hành Sơn, Đà Nẵng, Việt Nam
ORGANIZER_CONTRACT_PLATFORM_REPRESENTATIVE_NAME=Nguyễn Huy Vũ
ORGANIZER_CONTRACT_PLATFORM_REPRESENTATIVE_TITLE=CEO
```

The operator must confirm the supplied platform identity before actual use. Blank identity overrides still block new issuance; no tax identifier is generated. Set `ORGANIZER_CONTRACT_ENABLED=false` to explicitly disable new managed issuance/signing. The platform representative comes from configuration, the authenticated approving administrator and approval time come from the reviewed application, and the organizer representative comes from the approved application. The current configured platform commission is captured when the agreement is issued; rental VAT follows the applicable rate rather than a hardcoded 10%.

Environment variable values can contain Vietnamese directly. Bundled Java `.properties` defaults use Unicode escapes to preserve accented names across machines. Existing explicit server properties override these defaults, including an older `app.organizer.contract.enabled=false`; remove that override or set it to `true` when enabling deployment. Existing unsigned demo records do not automatically become managed agreements when configuration changes; back up and explicitly replace the selected unsigned record. Never rewrite an already signed artifact or its evidence.

Configure working SMTP credentials and sender through the existing mail properties (`MAIL_HOST`, `MAIL_PORT`, `MAIL_USERNAME`, `MAIL_PASSWORD`). Required OTP delivery errors are returned rather than treated as successful delivery. Never commit credentials or actual developer configuration. Production does not require the `local` profile or the local-demo switch. The older local-only demo gate remains for old demo agreements.

## Storage and access

### Moving existing local PDFs between machines

The tracked helper `scripts/contracts/portable-contracts.mjs` runs with Node and no added dependencies. Stop agreement writers, back up the matching database, and copy artifacts through a private transfer location. These commands print counts only and keep stored keys/PDF hashes unchanged:

```text
node scripts/contracts/portable-contracts.mjs backup /private/current-contracts /private/new-transfer-directory
node scripts/contracts/portable-contracts.mjs restore /private/transfer-directory /private/server-contracts
node scripts/contracts/portable-contracts.mjs restore /private/transfer-directory /private/server-contracts --apply
```

Restore first validates every manifest filename, size and SHA-256. The first restore command is read-only; `--apply` writes only missing files, never overwrites differing existing PDFs and can be retried. Keep the transfer directory private. Set `ORGANIZER_CONTRACT_DIRECTORY` to the restored path or copy into the mounted persistent contract volume before reopening writes. Cloudinary references already work across servers sharing the same private provider account. Copying database rows alone cannot recover missing local files. The tool does not upload data to third parties or rewrite immutable signed artifacts.

Docker Compose uses the named `organizer-contracts` volume at `/app/data/organizer-contracts`; the Docker image grants its unprivileged application user ownership of this private directory. PDFs survive container replacement with the same volume. Keep and back up this volume with the database; deleting volumes (for example, `docker compose down -v`) deletes these artifacts. No Cloudinary account is required for this single-server configuration. For a native JAR deployment, set `ORGANIZER_CONTRACT_DIRECTORY` to a persistent writable private directory. Do not use an ephemeral deployment filesystem.

For several backend replicas or ephemeral hosting, set `ORGANIZER_CONTRACT_CLOUDINARY_ENABLED=true` and supply the existing Cloudinary credentials. Copying a database without its files does not transfer old local artifacts; retain their volumes or explicitly migrate them before moving hosts.

## Identity documents and OCR deployment

The Docker image already installs Tesseract with `vie` and `eng` and checks both language packs while building. Identity-card validation checks image format/readability, front/back sides, matching readable identity numbers and the representative's full name against the labelled name read from the front card. It does not verify civil-registry records or facial identity. Administrator review remains necessary.

Flyway V33 adds nullable `organizer_document.identity_holder_name`, populated only from server-side OCR and bound to the corresponding private document version. Full names are compared without Vietnamese diacritics (including Đ/D), case, Unicode-composition or whitespace differences on both card sides. Fully accented, unaccented and partly accented input is accepted when every letter and word position matches; missing, additional or reordered words still fail. Original entered and recognized names retain their spelling and accents. Missing or ambiguous OCR names require a clearer photo. Drafts may receive either the name or the card first, but the later value must match before saving, submitting or approving. The authenticated owner-only `POST /api/organizer/applications/current/representative-name-check` accepts `{applicationId, representativeName}` and returns `{valid, message}` without exposing the stored OCR name. Photo/pair preflight responses include only their extracted `holderName` for immediate input comparison by the owner; full OCR text and identity numbers are not returned.

The frontend debounces comparisons with a stored front card, aborts stale requests, and reuses the photo preflight name while typing so it does not repeat OCR for each keystroke. The backend independently enforces the rule for both upload flows, draft edits, initial/final submissions, resubmissions and approval. Previously stored draft cards are inspected lazily once under the profile lock. Existing signed/approved profiles are not backfilled or rewritten. Matching does not autofill or overwrite the applicant's name.

Accented names use the pinned official `tessdata_best` Vietnamese model bundled with the application (source revision, SHA-256 and Apache license are under `src/main/resources/ocr/tessdata-best-vie`). OCR locates the labelled name region, scales it within bounded dimensions and requires two exact readings from small deskew variants. Recognition preserves accents and never guesses a name from user input; only the subsequent comparison ignores diacritics. If legacy OCR metadata differs in letters from an edited name, the owned front image is read again under the profile lock; accent-only differences reuse its recognized name. A bounded name-only cache keyed by immutable file reference prevents repeating this work for every keystroke. Raw OCR text and image data are not logged or sent to an external OCR provider.

Docker Compose mounts a separate `organizer-documents` volume at `/app/data/organizer-documents` and configures `APP_ORGANIZER_DOCUMENTS_DIRECTORY`. Both private volume directories belong to the unprivileged application user with mode `700`; neither is a public resource directory. Non-Local deployments use private filesystem storage by default. Existing private Cloudinary references remain readable through their provider. Preserve both volumes together with the database across redeployments.

For a native JAR deployment, select `SPRING_PROFILES_ACTIVE=prod`, install Tesseract and the `vie`/`eng` packs, and configure `APP_ORGANIZER_DOCUMENTS_DIRECTORY` and `ORGANIZER_CONTRACT_DIRECTORY` as absolute private paths on persistent writable storage. `OCR_TESSERACT_COMMAND` and `OCR_TESSDATA_DIR` optionally override the executable and language-data directory. OCR installation/language failures are server errors; checking is not silently skipped and documents are not accepted just because OCR is unavailable.

For several replicas or ephemeral hosting, enable `ORGANIZER_DOCUMENTS_CLOUDINARY_ENABLED=true` as well as the separate agreement-cloud flag, and configure the existing Cloudinary credentials. Explicit server flags keep precedence over bundled defaults. These deployment defaults do not change Local document storage, document access controls, OCR rules, signing authorization, or payment calculations.

With private cloud storage enabled, generated original and signed PDFs are authenticated raw PDF assets under the `Contracts` folder. Stored references fit the existing 80-character columns, so no schema migration is required. A second backend using the same database and Cloudinary account can retrieve those artifacts without the first machine's home directory. PDF bytes are served only after existing owner/admin checks, never as public Cloudinary URLs. Cloud failures do not silently fall back to a machine-local file when cloud storage is enabled; failed DB transactions compensate their new uploads.

Old local UUID references are still readable on the backend that retains their original files. Copying a database alone cannot transfer those files. Keep a persistent contract directory or arrange an explicit verified migration of old artifacts before moving that backend; this change does not rewrite old agreement hashes or records.

The frontend uses the configured backend API base or same-origin `/api`; for deployment, configure the reverse proxy or `VITE_BACKEND_API_URL` and the backend CORS/client URLs for the real site. A different client machine talks to that backend and does not need a local copy of any PDF. Each developer running their own backend must configure their own database, SMTP and storage.

## Separately signed name/address corrections

Flyway V21 adds `organizer_contract_addendum` without changing existing agreement rows. A verified active Organizer can list, read and sign only addenda attached to their own signed managed agreement. An active administrator issues the fixed name/address-encoding correction from configured platform identity, referencing both the parent agreement and its signed-PDF SHA-256. The correction cannot change the platform legal name or tax ID. One correction-template version per parent is enforced by a unique constraint and the profile lock; retrying issuance returns the existing version.

- Admin list/issue: `GET` / `POST /api/admin/organizer-applications/{profileId}/contract/addenda`. Issue body: `{contractId, contentHash}` for the original agreement.
- Owner list: `GET /api/organizer/contract/addenda`.
- Owner OTP/sign: `POST /api/organizer/contract/addenda/otp` with `{addendumId, contentHash}`; `POST /api/organizer/contract/addenda/sign` additionally requires `{otp, consent: true}`.
- Private PDF: `GET /api/organizer/contract/addenda/{id}/pdf` or the matching administrator path `/api/admin/organizer-applications/{profileId}/contract/addenda/{id}/pdf`.

The owner reads the separate PDF, confirms authority/consent and explicitly requests email OTP. OTPs are hashed, expire after 10 minutes, permit at most five incorrect attempts, have a 60-second resend cooldown and a five-send hourly limit. SMTP failure rolls back the undelivered code. Correct signing consumes the OTP and saves a separate signed receipt; retries return the committed signed record. Issuance/signing are audited and do not change the parent's PDF, content/hash, original signature time or account role. Cloud storage uses the same private `Contracts` folder and failure-compensation rules as agreements. Issuance itself does not send email or sign on behalf of the owner.

## Verification coverage

Tests cover non-local issuance and OTP signing, both approval/signing evidence in the PDF, private cloud retrieval across two backend instances, rollback cleanup, unconfigured deployment rejection, and the existing lifecycle/ownership/OTP safeguards. They use mock mail/cloud providers; real SMTP delivery and cloud access must be checked in the configured deployment environment. The template needs the operator's legal/business review before real use; it is not an external legal certification.

## Session activation after signing

`POST /api/organizer/contract/sign` returns `{ contract, session }` inside the standard API envelope.
`contract` is the existing agreement DTO. `session` uses the existing login `AuthResponse` fields:
`accessToken`, `tokenType`, `expiresAt` and `user`. It is issued atomically with a successful
USER-to-ORGANIZER signing transition. An already-authenticated Organizer's idempotent retry returns
`session: null`; it cannot use signing retries to extend its token lifetime. The response is `no-store`.

The frontend installs the new session before refetching onboarding data or entering
`/dashboard/organizer`. Late 401 responses for the replaced JWT do not invalidate the new session.
Invalid OTPs still increment the existing attempt counter and do not issue a session or navigate.
