# NoobJSK Browser 7.3.3 — Location & Capture Fixes

Source: `com.noobjsk.browse` v7.3.3 (versionCode 20260823), Via-based browser with the
`com.noobjsk.capture.*` HTTP-capture engine and `assets/njcap.js` bridge (contract v11 → v12).

## Files

The two uploads were ZIP archives with a `.txt` suffix; they were renamed before inspection:

| Renamed original | Fixed archive | Readable patch tree |
| --- | --- | --- |
| `apktool_smali_resources.zip` | `apktool_smali_resources_fixed.zip` | `fixed/apktool/` |
| `jadx_sources.zip` | `jadx_sources_fixed.zip` | `fixed/jadx/` |

`apply_fixes.py` regenerates the fixed archives from the originals + `fixed/` patch tree.

> The **smali** tree is authoritative for rebuilding the APK — jadx Java output is
> decompiled reference only (some jadx methods have broken control flow; the smali
> matches the original compiled DEX).

## 1. Location permission fix

### Root causes found
1. **Default global location policy was BLOCK.** `w9/k.g2()` and `x9/m.a()` initialize
   `webflag` to `0x5c0669d`. Bit `2` (`w9/p.u()` / "Ask first before allowing sites to
   know your location") was **clear**, so `e8/y0.N(origin)` returned `2` (deny) for
   every site and `onGeolocationPermissionsShowPrompt` immediately called
   `callback.invoke(origin, false, false)` — no prompt ever appeared.
2. **Callback fired before the Android runtime permission was granted.** `e8/y0.I()`
   (dialog Allow) and `e8/y0.h()` (site already allowed) called
   `GeolocationPermissions.Callback.invoke(origin, true, ...)` and only *then*
   requested `ACCESS_FINE_LOCATION`/`ACCESS_COARSE_LOCATION` asynchronously via
   `Q()` → `c8/s6.pa()`, whose result callback (`y0.J()`) ignored the grant result.
   WebView's geolocation provider reads `LocationManager` using the app's OS
   permission, so the first site request failed with `PERMISSION_DENIED` /
   `POSITION_UNAVAILABLE` even after the user tapped Allow.
3. **Already-granted permissions were reported as denied.** `c8/s6.pa()` called
   `aVar.a(strArr, false)` when no runtime prompt was needed, denying
   `PermissionRequest`s for camera/microphone even when OS permissions were granted.

### Changes applied
- `w9/k.smali`, `x9/m.smali`: default `webflag` `0x5c0669d` → `0x5c0669f` (bit 2 set = ASK).
- `com/noobjsk/capture/CapLocationFix.smali` (new), hooked from `mark/via/Shell.smali`
  `onCreate` right after `CapInit.start(this)`: one-time migration for **existing
  installs** (upgrade keeps app data and therefore the old `webflag`). Sets bit 2
  once under `noobjsk_capture_prefs:loc_ask_migrated_v1`, never overriding a later
  explicit user choice.
- `e8/y0.smali`: new `T(callback, origin, host, retain)` — checks actual OS grant of
  FINE or COARSE via `g6.f.g()`; grants immediately if held, otherwise requests
  both permissions through `e8/z0.c()` and waits for the result.
- `e8/y1.smali` (new, implements `e8/z0.a`): on permission result re-checks OS
  grant, persists the site decision (`S(host, 1|2)`) when "remember" was checked,
  and calls `callback.invoke(origin, granted, retain)` with the **real** outcome.
- `c8/s6.smali` `pa()`: reports `true` for the already-granted permissions path.

`AndroidManifest.xml` already declares `ACCESS_FINE_LOCATION`,
`ACCESS_COARSE_LOCATION`, and `setGeolocationEnabled(true)` is already set in
`e8/i.java`, so no manifest change was required.

## 2. Capture engine fixes (HTTP-Canary-like feature)

### Reliability / correctness (smali)
- `com/noobjsk/capture/CapHook.smali`:
  - `FORWARD` now includes `Cookie`, `Authorization`, `Referer`, `Origin` in
    addition to `User-Agent`, `Accept`, `Accept-Language`, so the mirror fetch
    used to record response bodies sees the same session as the page.
  - `shouldInterceptRequest` **no longer substitutes** the mirror-fetched
    response for the page's real response. Previously every GET was downloaded
    twice and the unauthenticated mirror response replaced the real one,
    breaking logged-in sites, CORS, and doubling bandwidth.
  - Mirror wait reduced from 4500 ms to 2000 ms to limit WebView IO-thread stalls.
- `com/noobjsk/capture/CapStore.smali` `park()`: enforces `PEND_MAX = 64` on the
  in-memory pending-request-body map (the constant existed but was never used),
  preventing unbounded memory growth on chatty pages / no-row responses.
- `assets/njcap.js` (bridge contract v11 → v12, matched across `CapBridge`,
  `CapSelfTest`, `CapSelfTestActivity`, `y3/j`, `y3/q`):
  - Captures normal **user-clicked form submissions** via a capturing
    `document.addEventListener('submit', ...)` listener; previously only
    `HTMLFormElement.prototype.submit()` was hooked, so nearly all real form
    POST bodies were lost. De-duplicated against the `submit()` wrapper.
  - `fetch` response wrapper skips cloning non-textual or >256 KiB responses
    (video/download bodies previously caused JS memory spikes and freezes).
  - `serBody()` slices `TypedArray`/`DataView` views to `byteOffset/byteLength`
    instead of base64-encoding the entire backing `ArrayBuffer`.
  - WebSocket wrapper captures binary frames and flushes frames on a 1.5 s
    timer while the socket is open (previously frames were only reported on
    close, so live streaming sockets lost all frames), plus de-duplicates flushes.

## Rebuild the APK

On a machine with Java 17+, apktool 2.11.1, zipalign and apksigner (Android SDK):

```bash
# Start from your ORIGINAL base.apk (the one these dumps came from)
apktool if framework-res.apk        # only if apktool asks for framework resources
apktool d base.apk -o build
# Apply the patched files from apktool_smali_resources_fixed.zip over build/
# (or unzip apktool_smali_resources_fixed.zip -d build/ if it matches your apktool version)
apktool b build -o NoobJSK-v7.3.3-fixed-unsigned.apk
zipalign -v -p 4 NoobJSK-v7.3.3-fixed-unsigned.apk NoobJSK-v7.3.3-fixed.apk
apksigner sign --ks your-keystore.jks --out NoobJSK-v7.3.3-fixed-signed.apk NoobJSK-v7.3.3-fixed.apk
```

Because the original signing key is not in these archives, the rebuilt APK must
be signed with your own key and installed over the existing app **only if the
signature matches**; otherwise uninstall the old version first (app data,
including captures and settings, will be cleared).

## Verification suggested after rebuild

1. Visit a geolocation site (e.g. https://www.whatismyip.com or a leaflet map)
   in a private tab: the "would like to use your location" dialog must appear,
   and after Allow the Android location permission prompt must appear/count as
   granted before the site receives coordinates.
2. Open the in-app Capture self-test (`CapSelfTestActivity`) and run all cases
   `T0_boot` … `T12_ssl`, expecting bridge version `12`.
3. Submit a normal login/search form by tapping the button: the POST row must
   show `req_body_state=1` with the form fields.
4. Browse a logged-in site with capture enabled: pages must load normally
   (no logout / broken assets caused by response substitution).

## GitHub Actions build (verified)

`.github/workflows/build-noobjsk-fixed.yml` rebuilds, zipaligns, and signs the
APK on `ubuntu-latest` (Java 17 + Android SDK 36 + apktool 2.11.1) and uploads
it as the `NoobJSK-v7.3.3-fixed` artifact. The first successful run was
https://github.com/jagat764/noobjsk-releases/actions/runs/52914000395 —
download the artifact zip from that run page, unzip it, and install
`NoobJSK-v7.3.3-fixed.apk`. It is signed with a **CI debug key** (no
`KEYSTORE_*` repository secrets configured), so uninstall the old app first
unless you add your release keystore as repository secrets
(`KEYSTORE_BASE64`, `KEYSTORE_PASSWORD`, `KEY_ALIAS`, `KEY_PASSWORD`).
Pushing a `v*` tag additionally attaches the APK to a GitHub Release.

## Caveats

- The smali changes were validated structurally (method/label/register checks)
  in this environment (which has no Java/apktool/Android SDK), `assets/njcap.js`
  passed `node --check`, and the GitHub Actions build above now assembles,
  aligns, signs, and verifies the APK — but it has **not yet been run on a
  device**, so complete the verification checklist below after installing.
- The base APK is a modified Via 7.3.3 build (arm64 R8 obfuscated); class names
  such as `e8/y0`, `w9/k`, `c8/s6` come from that build's R8 mapping and are
  specific to this version.
