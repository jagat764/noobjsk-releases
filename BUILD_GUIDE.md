# NoobJSK — how to get the app on your phone

This folder is the complete source code of **NoobJSK**, a tabbed browser for Android and
iOS (Expo / React Native, package id `com.noobjsk.browser`).

A prebuilt APK is already in this repository ([`NoobJSK-v1.0.0-release.apk`](./NoobJSK-v1.0.0-release.apk)).
To build a **fresh** one from source, use the GitHub Actions workflow — it needs nothing
installed on your computer.

---

## Easiest: build the APK with GitHub Actions

Nothing to install: no Node, no Android Studio, no Java, no Expo account. The build runs on
GitHub's servers.

1. Open https://github.com/jagat764/noobjsk-releases/actions/workflows/build-apk.yml
2. Click **Run workflow**, keep branch `main`, click the green **Run workflow** button.
3. Wait for the **Build Android APK** run to go green (about 10–20 minutes).
4. Open the run page and download **`NoobJSK-v1.0.0-release.apk`** from the **Artifacts**
   box at the bottom. Install it as described below.

The workflow also runs automatically on every pull request and on every push to `main`,
so you always get an APK to test from a PR run.

**A permanent download link:** tag the release and push the tag — the workflow attaches
the APK to a GitHub Release.

```bash
git tag v1.0.0
git push origin v1.0.0
```

Then find it under **Releases** on the repository page.

### Installing it on your phone

Copy the `.apk` to your phone (USB, Google Drive, or download it straight on the phone),
open it with your file manager and tap **Install**. Allow "install unknown apps" for the
app you used, if Android asks. See also [Installing over an older build](#installing-over-an-older-build).

---

## Android: build it yourself in Expo's cloud (free)

If you would rather build it under your own Expo account:

1. Create a free account at https://expo.dev/signup.
2. Unzip this folder, open a terminal inside it, and run:

   ```bash
   npm install
   npm install -g eas-cli
   eas login
   eas init
   eas build --platform android --profile preview
   ```

   - `eas init` links the project to your account the first time; answer **Yes**.
   - When asked to generate a new Android keystore, answer **Yes**. Expo stores it for
     you, so every later build is signed with the same key and installs as an update.
3. The build runs in Expo's cloud. Free accounts wait in a low-priority queue, which at
   busy times can take over an hour. When it finishes, the terminal and the page on
   expo.dev show a link and a QR code. Open it on your Android phone, download the `.apk`
   and install it (allow "install unknown apps" for your browser when Android asks).

The free plan includes a limited number of builds per month (about 15 Android builds —
see https://expo.dev/pricing).

## Android: build it on your own machine (no Expo account)

Same steps GitHub Actions runs. Needs Node.js 20+, JDK 17 and the Android SDK
(`ANDROID_HOME`), about 8 GB of free disk.

```bash
npm install
npm run typecheck
npx expo prebuild --platform android
cd android
./gradlew :app:assembleRelease
# APK: android/app/build/outputs/apk/release/app-release.apk
```

The release build is signed with the Expo-generated **debug** key that ships in
`android/app/debug.keystore`, so it installs on any device but cannot be uploaded to the
Play Store. For a store upload, add your own keystore to `android/app/build.gradle`.

---

## Installing over an older build

If you have an **older NoobJSK APK signed with a different key**, Android refuses to
install over it (`INSTALL_FAILED_UPDATE_INCOMPATIBLE`) because the signing certificate
changed. Uninstall the old one first:

```bash
adb uninstall com.noobjsk.browser
adb install noobjsk-preview.apk
```

Uninstalling removes the app's saved bookmarks, history and tabs. Keep the same Expo
account for future builds so this only ever needs doing once.

---

## Try it before building (optional)

Install **Expo Go** from the Play Store, then on your computer:

```bash
npm install
npx expo start
```

Scan the QR code with Expo Go. This runs the JavaScript live, so it is the quickest way
to check the layout. The camera scanner needs a real build — Expo Go does not run every
native module the same way.

---

## What the app does

| Area | Details |
|---|---|
| **Tabs** | Real multi-tab browsing with a tab switcher, per-tab history, new tab and close. Tabs persist across restarts. |
| **Address bar** | Typed text becomes a URL or a search on your chosen engine. Blocks `javascript:`, `data:`, `file:` input. |
| **Bookmarks** | Save/remove with the star, searchable list, jump straight to the page. |
| **History** | Newest first, searchable, remove one entry or clear all (with confirmation). |
| **Downloads** | Page downloads are handed to the system downloader and listed inside the app. |
| **QR scanner** | Camera-based QR scanning that opens the link; full permission handling. |
| **Ad blocking** | Hides common ad slots with injected CSS, togglable. |
| **Desktop mode** | Sends a desktop user-agent, togglable. |
| **JavaScript** | Can be turned off for pages that misbehave. |
| **Themes** | Full light and dark palettes that follow the phone's setting. |
| **Animations** | Staggered fade-in lists, press springs, progress bar, animated counters, breathing glow, toast pop-ins. |
| **Privacy** | No account, no analytics, no network calls of its own. Everything is stored on the device. |

## Permissions

Only **camera** is declared (`android.permission.CAMERA`, with the iOS
`NSCameraUsageDescription`). It is requested:

- **at the moment you open the scanner**, never at launch;
- **gracefully** — saying no keeps the app fully usable, since you can still paste links;
- with a **blocked** state that offers a button into the system settings;
- with a **Re-check** button in Settings → Permissions that reports the live state.

Nothing else is requested. No location, no storage, no contacts, no notifications.

---

## iPhone and the app stores (optional)

- **iPhone** needs an Apple Developer Program membership (99 USD/year). Then run
  `eas build --platform ios --profile production` and `eas submit --platform ios`, and
  install it through TestFlight. Details: https://docs.expo.dev/submit/ios/
- **Google Play** needs a developer account (one-time 25 USD). Then run
  `eas build --platform android --profile production` and `eas submit --platform android`.
  Details: https://docs.expo.dev/submit/android/

---

## Settings you may need to fill in

- `app.json` → `name` (shown under the icon), `version`, `android.package`, and the icon
  files in `assets/images/`.
- `.env.example` → copy to `.env` only if you add a backend later. Values in `.env` are
  bundled into the app and readable by anyone who has it: never put passwords or secret
  keys there.

---

## Credits

- **NoobJSK** — design, build and maintenance
- Telegram channel: **https://t.me/noob_jsk**

Both are shown inside the app on the **About** tab.

---

## What was and was not checked

Checked before delivery: the code type-checks, and the Android JavaScript bundle
compiles (`expo export --platform android`). Dependency versions match the installed Expo
SDK.

Not checked: running on a real device. Nothing in this sandbox can install or launch an
app. Test the installed build before sharing it, and report anything that misbehaves with
a screenshot.
