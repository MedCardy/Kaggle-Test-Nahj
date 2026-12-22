# Nahj Studio — Public Sync Edition

One static repository, no build step. Both website and study state are public. Publish the supplied translation and embedded PDF only if you have permission to publish them.

## Setup
1. Create a public repository `MedCardy/nahj-studio` (initialize with README).
2. Upload `index.html` and `.nojekyll` to its root; commit to `main`.
3. Settings → Pages → Deploy from a branch → main → / (root) → Save.
4. Open the published URL shown by Pages (expected: https://medcardy.github.io/nahj-studio/).
5. Create a fine-grained personal access token: https://github.com/settings/personal-access-tokens/new. Select only `nahj-studio`; grant Contents: Read and write (Metadata read is automatic). Set an expiration. Never put the token into chat, repo files, or backups. This permission allows writing site files too; use only your trusted deployment.
6. In the site: Contents → Storage & Sync → GitHub Sync. Repository: `MedCardy/nahj-studio`. Enter your token, Connect, and accept the public data warning.

## Storage
- Local auto-save immediately; cloud auto-sync after a short debounce when connected. Check status for successful sync. Public study data is stored in `nahj-studio/study-state.json` on the same repo's default branch. Each update can trigger a Pages rebuild.
- Your notes, reading history, highlights, settings and past versions of those data are public. Token stays in browser session storage only; reconnect on a new session/device. Never share it.
- Export downloads JSON; Import backup restores it. Save As exports the entire HTML. Neither includes the token.
- Reset downloads a backup and resets study state (including syncing reset if connected). Old commits may retain the prior data.
- Conflict detection pauses writes; reconnect and explicitly choose CLOUD or LOCAL. Export before replacing data.

## Optional command-line publishing
Run `bash deploy.sh` inside the extracted folder with Git and GitHub CLI installed and authenticated. It creates a new public repository only; it refuses to overwrite an existing one. It requires confirmation of publication rights.
