# Identity-card checks in Docker deployments

The identity-check implementation is committed source, not a local installation patch. The backend branch includes:

- Full-name normalization across case and Unicode whitespace; omitted Vietnamese marks are accepted, conflicting supplied marks are rejected.
- Front-side name reading, local QR decoding and printed-detail consistency checks.
- Independent back-side MRZ reading, document-number checks and front/back consistency checks.
- Representative-name validation during draft changes, document saves and final submission.
- The bundled Vietnamese `tessdata_best` model under `src/main/resources/ocr/`, including provenance and license.
- Flyway V33, which stores recognized holder names on private document records.

The frontend has its own committed name comparison and revalidation flow in `feature/frontend`, including
`organizer-application/api/identity-name.ts`, `hooks/use-representative-identity-validation.ts`, and
`organizer-lifecycle/components/correction-documents.tsx`. Both deployments must use the intended frontend/backend
versions. A frontend success message alone does not bypass backend checks.

## Deploy the corrected backend

Merge the reviewed `codex/identity-name-phone-validation-be` changes into `feature/backend`, then pull the merged
backend branch on the build machine. Deploy the matching `codex/identity-name-phone-validation-fe` changes as well.
The backend isolates the MRZ name row and reads it with the bundled model, avoiding distribution-specific English
OCR differences. Each OCR process defaults to one OpenMP worker to avoid CPU oversubscription on a VPS.

## Name-validation behavior

- `Nguyen Huy Vu`, `Nguyen Huy Vũ` and `Nguyễn Huy Vũ` match an authoritative `NGUYỄN HUY VŨ` reading.
- `Nguyễn Huy Vủ`, changed letters, omitted/extra words and reordered words fail validation.
- NFC/NFD Unicode forms, normal spacing and letter case do not change the result. Conflicting or duplicated marks do.
- MRZ has no Vietnamese accents. An unaccented name can be checked against a back photo alone. Accented input needs
  the matching front/QR name to establish its marks; absence of that evidence is reported explicitly, never as a
  successful accent check. Front/back document numbers must still agree.
- Photo preflight, name edits, saving, replacement uploads and submission use the same server guard. The frontend
  rechecks selected-photo evidence immediately when input changes and cancels obsolete OCR requests.
- Single-photo preflight remains independent of stored opposite-side photos. A stored front supplies optional accent
  evidence only when the strict pair check succeeds. A mismatching or unavailable stored photo does not invalidate
  the new standalone photo; saving still requires the complete pair checks without that optional fallback.
- Organizer contact numbers accept ordinary Vietnamese mobile and geographic landline ranges, domestic `0` or
  international `+84`, with optional space/dot/hyphen formatting. Validation checks structure, not subscriber ownership.

Build using `spring-starter/Dockerfile`, with `spring-starter` as the Docker build context. For example, from that
directory, replace the image name and tag with the deployment's actual values:

```sh
docker build --pull -t YOUR_BACKEND_IMAGE:YOUR_NEW_TAG .
```

The Dockerfile builds the backend JAR, checks the bundled model's checksum and JAR entries, installs Tesseract with
`vie` and `eng`, and runs a small OCR initialization check. Replace the running backend container with this new image
using the deployment's existing configuration. Restarting an old container does not install new code. Rebuilding only
the Vercel frontend does not update backend OCR.

The current `feature/backend` branch also includes `.github/workflows/deploy-backend.yml`. It runs on pushes to
`feature/backend` and invokes the VPS operator's `deploy` command over SSH. Pushing the OCR feature branch alone does
not trigger this workflow. After merging, check that deployment's Actions run and confirm the operator's server-side
command actually rebuilds the image and recreates the container; the command implementation lives on the VPS, not in
this repository. Do not change SSH credentials or production configuration just to test OCR.

If the VPS uses a different Dockerfile, carry over the OCR packages, bundled JAR resources and private writable storage
configuration. Do not copy a developer's Windows paths or local properties into the production image.

## Check the running container

Use the actual backend container name in place of `YOUR_BACKEND_CONTAINER`:

```sh
docker exec YOUR_BACKEND_CONTAINER tesseract --version
docker exec YOUR_BACKEND_CONTAINER tesseract --list-langs
docker exec YOUR_BACKEND_CONTAINER sh -c 'test -w /tmp && echo "OCR temporary directory writable"'
```

The language list must contain both `vie` and `eng`. By default, use `tesseract` on the container's PATH and its installed
language directory. Set `OCR_TESSERACT_COMMAND` or `OCR_TESSDATA_DIR` only when an intentional container-specific
override is necessary. A Windows executable path or a host-only model path will not work inside a Linux container.
The bundled high-quality Vietnamese model is extracted to the application user's temporary directory at runtime.

Use the existing production profile and database configuration. Confirm Flyway V33 is applied by the normal release
workflow; do not edit applied migrations or change the deployment's migration target without checking its release plan.
Preserve the existing private document volume or configured private cloud storage across container replacements.
Sharing a database alone does not transfer previously uploaded private image files.

After deployment, sign in normally and test a front photo, a back photo and a matching pair. Names with and without
Vietnamese accents, mixed accents and mixed letter case should match when every name component is identical. A
different name or mismatched card pair must still fail. Real-image OCR quality also depends on the deployed Tesseract
version and language data; do not promise every possible image will be recognized.

## Interpret failures

- Auto-detection tries the front side first for one photo. A wrong-side `400` followed by a successful back-side request
  can be expected. Inspect the final request and response before diagnosing an outage.
- A name-mismatch response means the recognized name and representative name differ. Check the authenticated
  `identity-photo-check` response's `holderName`; do not log identity numbers or full OCR output.
- `401` indicates an authentication/session problem, not proof that OCR is absent.
- A server error mentioning missing OCR configuration or language data requires checking the running container.
- A gateway upload-size rejection or timeout requires checking the reverse proxy and application request limits.

Keep credentials, cookies, bearer tokens, full card images and OCR text out of shared deployment logs. Container
installation checks do not replace an authenticated end-to-end test on the deployed frontend and API.
