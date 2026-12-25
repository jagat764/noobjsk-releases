# NoobJSK

NoobJSK is a tabbed browser for Android (and iOS) built with **Expo / React Native**
(package id `com.noobjsk.browser`).

This repository contains **both the full source code and the release APK**.

## Download

- **Android APK:** [`NoobJSK-v1.0.0-release.apk`](./NoobJSK-v1.0.0-release.apk) — download it,
  allow "install unknown apps" for your browser when Android asks, and install it.

## Source code

The source in this repo is `noobjsk-app_v4` (Expo SDK 57, React Native 0.86):

```
app.json            Expo config (name, version, package id, permissions)
eas.json            EAS Build profiles (preview = APK, production)
package.json        Dependencies and scripts
src/                App code (tabs, browser, bookmarks, history, scanner, settings)
assets/images/      App icon
BUILD_GUIDE.md      Full build & install guide
.env.example        Example env file (copy to .env only if you add a backend)
```

### Build the APK with GitHub Actions (no local setup at all)

This repo builds the APK in the cloud with GitHub Actions — nothing to install on your
machine, no Android Studio, no Expo account.

- Open the [**Actions** tab](https://github.com/jagat764/noobjsk-releases/actions/workflows/build-apk.yml)
  and click **Run workflow** → **Run workflow** on `main`.
- Wait for the **Build Android APK** run to finish (about 10–20 minutes).
- Open the run and download the **`NoobJSK-v1.0.0-release.apk`** artifact from the
  **Artifacts** section at the bottom.

Tagging a version (`git tag v1.0.0 && git push origin v1.0.0`) also attaches the APK to a
GitHub **Release**, which is the permanent download link.

### Build your own APK locally (Expo cloud)

You need Node.js 20+ and a free Expo account. See [`BUILD_GUIDE.md`](./BUILD_GUIDE.md) for
the full guide. In short:

```bash
npm install
npm install -g eas-cli
eas login
eas init
eas build --platform android --profile preview
```

The build runs in Expo's cloud; when it finishes you get a link to download the `.apk`.

To build locally instead of in the cloud, see **Local build with GitHub Actions-equivalent
steps** in [`BUILD_GUIDE.md`](./BUILD_GUIDE.md).

### Try it without building

```bash
npm install
npx expo start
```

Scan the QR code with the **Expo Go** app to run the JavaScript live on your phone.

## Features

Tabs with per-tab history, address bar with search-engine fallback, bookmarks,
history, downloads handed to the system downloader, QR scanner, ad blocking,
desktop mode, JavaScript toggle, light/dark themes, and animations.
No account, no analytics — everything is stored on the device.

Only the **camera** permission is declared (for the QR scanner).

## Credits

- **NoobJSK** — design, build and maintenance
- Telegram channel: https://t.me/noob_jsk
