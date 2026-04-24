# Iframe Video App

## How it works

- The app loads **Bunny Stream embed URLs** in a **single WebView** (no native video player).
- The **top area** shows the active embed; the **list below** is the catalog. Tapping a row loads that URL in the same WebView.
- Data comes from **`BundledVideoRepository`** (see `lib/app/app_binding.dart`). Swap the repository to plug in API/CMS data later.

## Fullscreen

- The **app stays in portrait** (`main.dart` + Android manifest + iOS portrait).
- **Android:** When the player’s **in-page fullscreen** runs, the WebView uses HTML5 fullscreen. **`AndroidHtmlFullscreenSupport`** routes that into Flutter: a **rotated layer** fills the screen so video looks landscape while the activity does not rotate. **Close** exits and restores the normal chrome bar.
- **iOS:** Inline playback is enabled in **`WebviewPlatformParams`** so video stays in the WebView; use the **embed’s own fullscreen** control when the site supports it.

## Run

```bash
cd iframe_video_app && flutter pub get && flutter run
```

If the player shows a **network / DNS** message, the device or emulator cannot reach `iframe.mediadelivery.net`—check connectivity (emulator: Extended controls → network).

## Push to GitHub

From the project folder (use your real username and repo name):

```bash
cd iframe_video_app
git init -b main
git add -A
git commit -m "Initial commit: iframe WebView video feed"
```

Create a **new empty repository** on GitHub (no README/license if you want a simple first push), then:

```bash
git remote add origin https://github.com/YOUR_USER/YOUR_REPO.git
git push -u origin main
```

