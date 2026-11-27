# Changelog

## Unreleased

- Ignore the local `.scratch/` directory.
- WebLaunch stays on a local page and reloads the bridge in an iframe. A failed refresh no longer leaves a blank screen until the next manual start.
- Serve a Kindle variant of the page at `/?k=1`: the bridge injects the portrait scale and orientation WebLaunch used to apply on the device, so the native meta refresh updates the screen live instead of leaving a launch-time snapshot.
- WebLaunch loads the bridge over Wi-Fi at `192.168.8.4`. It does not use USBNetwork. The upstream loader (`index.html`, `pillowHelper.js`, `settings.js`) is gone. Mesquite 5.3.7.3 does not support its `createContentWindow` API, but renders widget content directly.
