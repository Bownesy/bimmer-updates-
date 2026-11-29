# Bimmer-OS & BimmerDash OTA Update Channel

Public **binaries-only** release distribution channel for **BimmerDash** and **Bimmer-OS** (source repositories remain private).

- **Manifest URL:** `https://raw.githubusercontent.com/Bownesy/bimmer-updates/main/manifest.json`
- Every APK listed in `manifest.json` is release-signed and SHA-256 verified by the in-app OTA updater before Android's package installer is invoked.

## Publishing a New Update Locally
Run `./publish-update.sh` (pass `--push` to commit and push to `origin/main`):
```bash
./publish-update.sh --notes-dash "Your BimmerDash changelog" --notes-os "Your Bimmer-OS changelog" --push
```
