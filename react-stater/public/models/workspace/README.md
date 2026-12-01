# Workspace background models

These models are bundled with the frontend. Runtime rendering does not contact external model providers.

Sources: https://polyhaven.com/models and https://tevy.dev/models

Models: CC0-1.0. See each model's original source URL in `manifest.json`.

Included assets: a complete office desk with monitor, keyboard, mouse and desk lamp; a mesh-back swivel chair; a low white storage cabinet; a potted plant; and a modern ceiling light. Balanced pairs leave the central aisle clear; no printer is loaded.

`manifest.json` records pinned source URLs, sizes and SHA-256 checksums. To reproduce the files, run `node scripts/fetch-workspace-models.mjs` from the frontend application directory. Poly Haven files are also checked against their upstream checksums; binary models are validated as glTF 2.

The Basis Universal texture transcoder is copied from the installed Three.js version and bundled in `decoders/basis/`, alongside its upstream Apache-2.0 license and file checksums. Meshopt decoding uses the MIT-licensed decoder distributed with Three.js. No runtime CDN is required.
