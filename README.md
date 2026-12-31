# NoobJSK Browser 7.3.3 — Fixed APK Source

This repository root is the **patched apktool project** for NoobJSK Browser
7.3.3 (`com.noobjsk.browse`, versionCode `20260823`). The source is uploaded
directly — there are no ZIP archives in this repo.

## Layout

- `apktool.yml`, `AndroidManifest.xml` — apktool project files
- `smali/` — patched smali bytecode source (authoritative for rebuilding)
- `res/` — decoded resources
- `assets/` — app assets, including the capture bridge script `assets/njcap.js`
- `README.md` — this help file

Only the apktool APK source is included. The separate jadx Java dump, patch
ZIPs, and helper scripts were removed as unnecessary.

## Build locally

You need Java 17+, apktool 2.11.1, and Android SDK build-tools (for
`zipalign` and `apksigner`) installed.

```bash
# From this repo root (the folder containing apktool.yml)
apktool b . -o NoobJSK-v7.3.3-fixed-unsigned.apk

zipalign -v -p -f 4 NoobJSK-v7.3.3-fixed-unsigned.apk NoobJSK-v7.3.3-fixed-aligned.apk

apksigner sign \
  --ks your-keystore.jks \
  --out NoobJSK-v7.3.3-fixed.apk \
  NoobJSK-v7.3.3-fixed-aligned.apk

apksigner verify --verbose NoobJSK-v7.3.3-fixed.apk
```

Sign with your own keystore. If your signing key differs from the currently
installed app, uninstall the old app first before installing this build
(app data such as captures/settings will be cleared).

## Fixes included

### Location permission

- Default global location policy now allows prompting: `webflag` default
  changed from `0x5c0669d` to `0x5c0669f` in `smali/w9/k.smali` and
  `smali/x9/m.smali`.
- `smali/com/noobjsk/capture/CapLocationFix.smali` migrates existing installs
  once (hooked from `mark/via/Shell.smali`) so upgraded installs also get the
  ASK setting without overriding a later explicit user choice.
- `smali/e8/y0.smali` (`T()` method) and new `smali/e8/y1.smali` check the
  Android runtime location permission before calling
  `GeolocationPermissions.Callback.invoke(...)`, request FINE/COARSE when
  needed, and report the real grant result.
- `smali/c8/s6.smali` (`pa()`) now reports granted permissions correctly for
  the already-granted path.

### Capture feature

- `CapHook` mirror fetches now forward `Cookie`, `Authorization`, `Referer`,
  and `Origin` in addition to the previous headers.
- The page's real response is no longer replaced by a mirror-fetched response,
  avoiding broken logged-in pages and double downloads.
- Mirror wait reduced from 4500 ms to 2000 ms.
- `CapStore.park()` enforces the pending-request cap (`PEND_MAX = 64`).
- `assets/njcap.js` updated to bridge v12: captures normal form submissions,
  fixes `TypedArray`/`DataView` slicing, avoids buffering large/binary fetch
  bodies, and flushes WebSocket frames live (including binary frames).
- DOM snapshots are retried after load and also sent on `pageshow`,
  `readystatechange`, and `beforeunload` for http/https documents (up to
  1 MiB), so main-frame HTML is captured more reliably across redirects.
- Parked XHR/fetch/form request bodies are retained correctly (pending-map
  pruning condition fixed), bodies are not attached to an already-captured
  row for repeated requests, and multipart form bodies are serialized as
  multipart instead of URL-encoded text.
- Display labels clarified: bodiless GET/HEAD requests show `[no request body]`,
  DOM-snapshot responses show `(DOM snapshot)`, and HEAD/204/304 responses
  show `[empty body]` instead of "not captured".
- DOM snapshots attach to the most recent matching document entry that has no
  response body yet (including trailing-slash URL variants), so a form
  submission's response page is recorded on the POST entry.
- Assembler fixes applied: `filled-new-array/range` and `invoke-direct/range`
  are used where more than 5 registers are required.

## Test after installing

1. Open a geolocation website: the site location dialog should appear, then
   the Android location permission flow, and the site should receive location.
2. Open the in-app Capture self-test and run cases `T0_boot` … `T12_ssl`;
   bridge version should show `12`.
3. Submit a normal form (for example a login/search form) by tapping the
   button: the capture entry should show the POST body.
4. Browse a logged-in website with capture enabled: pages should load normally.
