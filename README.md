# World TV Player — Free Open-Source IPTV Player

**World TV Player is a free, open-source IPTV player application for Xtream Codes accounts and M3U playlists.** Watch live TV channels from your own IPTV subscription on iPhone, Android phones, Fire TV Stick, Android TV boxes and Smart TVs — with a fast, simple interface, channel categories, search and smooth HLS playback.

> World TV Player is a **player only**. It does not provide, sell or include any channels, playlists or subscriptions. Bring your own playlist or Xtream Codes login from your provider.

## Features

- **Xtream Codes login** — enter your server URL, username and password; details are stored only on your device (browser local storage), never on a server
- **Live TV categories** — browse channels by category, exactly as your provider organises them
- **Channel search** — find any channel instantly
- **Channel logos** — loaded from your provider's playlist
- **HLS playback** — native HLS on iPhone/iPad (Safari), hls.js fallback on Android and desktop browsers
- **Progressive Web App (PWA)** — install it on your iPhone or Android home screen, no app store needed
- **Android APK** — lightweight native wrapper for Android phones, Fire TV Stick and Android TV
- **No hardcoded servers** — works with any Xtream Codes provider; nothing is bundled in
- **Private by design** — no accounts, no tracking, no analytics in the player

### Roadmap

- M3U / M3U8 playlist URL support
- Movies and series (VOD)
- TV guide (EPG)
- Favourites and recently watched
- TV remote (D-pad) focus navigation

## Screenshots

<!-- TODO: add screenshots of the login screen, channel list and player here, e.g. screenshots/login.png -->
_Screenshots coming soon — contributions welcome._

## Install

### iPhone / iPad (PWA)

1. Open the hosted player page in **Safari**.
2. Tap **Share**, then **Add to Home Screen**.
3. Open World TV Player from your home screen and sign in with your Xtream Codes details.

### Android phone / Fire TV Stick / Android TV (APK)

1. Build the APK (see below) or download it from the Releases page when available.
2. Copy the APK to your device and allow "install unknown apps" for your file manager or browser.
3. Install, open, and sign in with your Xtream Codes details.

On a Fire TV Stick you can sideload the APK with the Downloader app, or simply use the PWA in the Silk browser.

### Self-host the web player

The web player is a single static file. Serve `index.html`, `manifest.json` and `icon-512.png` from any static host or web server:

```bash
# local test
python3 -m http.server 8000
# then open http://localhost:8000
```

**HTTP panels and HTTPS pages:** browsers block an HTTPS page from calling an `http://` panel (mixed content). If your provider's server URL is HTTP-only, either host the player over HTTP on your own network, or set `PROXY_BASE` in `index.html` to your own HTTPS proxy endpoint that forwards the request. No proxy is included or operated by this project.

### Build the Android APK

Requirements: JDK 17 and Android SDK build-tools 34 / platform 34.

```bash
cd android
bash build.sh
# output: android/world-tv-player.apk (debug-signed)
```

## How to use

1. Get your **server URL, username and password** from your IPTV provider (Xtream Codes login details).
2. Open World TV Player and enter the three fields.
3. Pick a category, search for a channel, tap to play.

## FAQ

**Is World TV Player free?**
Yes — free and open source under the MIT licence.

**Does it include channels or a subscription?**
No. It is only a player. You need your own IPTV subscription or playlist from a provider.

**Which devices are supported?**
iPhone and iPad (PWA), Android phones and tablets, Fire TV Stick, Android TV boxes, and modern desktop browsers.

**Where are my login details stored?**
Only on your device, in local storage. They are sent only to the server URL you enter.

**Why won't my HTTP server URL connect from the hosted page?**
Mixed-content rules: an HTTPS page cannot call an HTTP panel. Use an HTTPS panel URL, self-host over HTTP, or configure your own proxy (see above).

## Disclaimer

World TV Player is a neutral media player, similar to VLC or other playlist players. It contains no content, channels, playlists or subscriptions, and the project does not provide or sell any media service. Users are responsible for ensuring they have the right to access any content they play with it, and for complying with the laws of their country.

Project home: https://worldiptvhub.online/

## Licence

MIT — see [LICENSE](LICENSE). You may use, copy, modify and distribute this software, including commercially, provided the copyright and licence notice are kept.
