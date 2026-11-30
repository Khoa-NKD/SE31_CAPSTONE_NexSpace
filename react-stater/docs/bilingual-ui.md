# Vietnamese and English interface copy

The existing language provider remains the source of truth. Its saved `nexspace_lang` preference controls the interface and document language. `UiText` renders controlled UI copy without adding DOM wrappers; `useUiString` provides the same lookup for string attributes. Unknown strings are returned unchanged. Inputs, API enums, identifiers, names, chat messages and user-authored descriptions are never rewritten by a DOM observer or by a data migration.

`src/lib/i18n/ui-copy.json` contains the merged English-to-Vietnamese copy. The source dictionaries preserve the reviewed translation groups; `ui-aliases.json` handles source variants with a shared canonical label. After editing those dictionaries, run `node scripts/i18n/merge-copy.mjs`. The reverse lookup supports switching Vietnamese source labels back to English. Domain-specific calls to `t` and existing bilingual components remain in use.

The review covers public, authentication, customer, organizer and administrator screens, including static JSX, controlled dynamic statuses/options, placeholders, accessible labels, calendar navigation and notifications. Sonner's localized wrapper preserves notification IDs, durations, promise results and action callbacks. It translates presentation nodes and follows language switches while a notification is visible. Backend exception strings are mapped for display without changing the API error contract.

Checks:

```text
node --test scripts/i18n/runtime.test.mjs
node --experimental-strip-types --test mock-server/test/organizer-identity-name.test.ts
node node_modules/typescript/bin/tsc --noEmit
node node_modules/vite/bin/vite.js build
```

These checks verify source integration, both translation directions and notification behavior. They do not establish that every possible server-generated or third-party message has a reviewed translation; newly introduced copy must be added to the dictionaries and used through the appropriate renderer. Contract PDF snapshots retain their issued legal text and are not translated or regenerated when the UI language changes.
