<div align="center">

<img src=".github/assets/icon.png" width="112" alt="">

# Shu

**An audiobook player for Android, Linux and Windows.**

Play the audiobooks you have as files, stream the ones on your Audiobookshelf or Jellyfin
server, and add more sources with small JavaScript extensions.

<a href="https://github.com/mtgims/shu/releases/latest/download/shu-android-arm64-v8a.apk"><img alt="Download for Android" src="https://img.shields.io/badge/Android-APK-e8b04a?style=for-the-badge&logo=android&logoColor=white"></a>
<a href="https://github.com/mtgims/shu/releases/latest/download/shu-linux-x64.tar.gz"><img alt="Download for Linux" src="https://img.shields.io/badge/Linux-tar.gz-e8b04a?style=for-the-badge&logo=linux&logoColor=white"></a>
<a href="https://github.com/mtgims/shu/releases/latest/download/shu-linux-x86_64.AppImage"><img alt="Download the Linux AppImage" src="https://img.shields.io/badge/Linux-AppImage-e8b04a?style=for-the-badge&logo=linux&logoColor=white"></a>
<a href="https://github.com/mtgims/shu/releases/latest/download/shu-windows-x64.zip"><img alt="Download for Windows" src="https://img.shields.io/badge/Windows-zip-e8b04a?style=for-the-badge&logo=windows&logoColor=white"></a>

<a href="https://github.com/mtgims/shu/releases"><img alt="Latest release" src="https://img.shields.io/github/v/release/mtgims/shu?style=flat&color=e8b04a&label=latest"></a>
<a href="LICENSE"><img alt="Licence" src="https://img.shields.io/badge/licence-GPL--3.0--or--later-e8b04a?style=flat"></a>

<br><br>

<img src=".github/assets/screenshots/desktop-home.png" width="860" alt="Shu on a computer: Home with Continue listening, rows of books and the player bar">

<img src=".github/assets/screenshots/phone-home.png" width="250" alt="Home on a phone">&nbsp;
<img src=".github/assets/screenshots/phone-player.png" width="250" alt="The player on a phone">&nbsp;
<img src=".github/assets/screenshots/phone-library.png" width="250" alt="The library on a phone">

</div>

---

## What it does

**Listening**

- The whole book at a glance: a bar split by chapter, how much you've heard, time left at your speed
- Speed from 0.5× to 3×, 15 and 30 second skips, and a short step back after a pause
- Every chapter remembers where you left it; bookmarks with notes
- A sleep timer that fades out (+5 minutes from the notification, or shake the phone)
- Tap the cover to pause, swipe it to change chapter

**Your books**

- Files you already have: MP3, M4B, M4A, FLAC, Ogg and more, with M4B chapters
- Audiobookshelf and Jellyfin libraries, with progress kept in step with the server
- A library that remembers your place in every book, as a list or a grid of covers
- One search across everything, starting as you type
- Downloads for offline listening

**On a phone**

- Lock screen, quick settings and Android Auto controls
- Downloads keep going with the screen off and wait for Wi-Fi unless you allow mobile data
- Driving mode: one big play button and a big "back 15 s". After 15 seconds the screen goes
  black, and the volume buttons take over (up plays or pauses, down goes back)

**On a computer**

- Keyboard shortcuts: Space, ← →, Ctrl+F, Ctrl+1 to Ctrl+5 for the tabs
- Media keys and desktop media widgets (MPRIS) on Linux
- A mini player: the window shrinks to a small card you can keep on top of everything else

<img src=".github/assets/screenshots/desktop-player.png" width="640" alt="The player on a computer, with the chapter list beside it">

Light and dark themes, six accent colours and a pure black mode are under
**Settings → Appearance**.

## Download

| Platform | File | |
|---|---|---|
| Android | [shu-android-arm64-v8a.apk](https://github.com/mtgims/shu/releases/latest/download/shu-android-arm64-v8a.apk) | Most phones from the last few years |
| | [shu-android-armeabi-v7a.apk](https://github.com/mtgims/shu/releases/latest/download/shu-android-armeabi-v7a.apk) | Older 32-bit phones |
| Linux | [shu-linux-x86_64.AppImage](https://github.com/mtgims/shu/releases/latest/download/shu-linux-x86_64.AppImage) | Runs anywhere, nothing to install |
| | [shu-linux-x64.tar.gz](https://github.com/mtgims/shu/releases/latest/download/shu-linux-x64.tar.gz) | Needs libmpv |
| Windows | [shu-windows-x64.zip](https://github.com/mtgims/shu/releases/latest/download/shu-windows-x64.zip) | |
| iPhone, iPad | [shu-ios.ipa](https://github.com/mtgims/shu/releases/latest/download/shu-ios.ipa) | Unsigned, see below |

Older versions are on the [releases page](https://github.com/mtgims/shu/releases).
macOS builds but hasn't been tested.

### Installing

- **Android**: open the APK. Android will ask you to allow installs from your browser or file
  manager.
- **Linux**: `chmod +x shu-linux-x86_64.AppImage` and run it. For the tar.gz, unpack it and run
  `shu/shu`; it needs libmpv (`libmpv2` on Debian and Ubuntu, `mpv-libs` on Fedora, `mpv` on
  Arch).
- **Windows**: unpack the zip and run `Shu\shu.exe`.
- **iPhone and iPad**: the `.ipa` isn't signed, so install it with a sideloading app such as
  SideStore or AltStore, which signs it with your own Apple ID. With a free Apple ID it needs a
  refresh every 7 days (SideStore can do that on the device). Torrent books don't play on iOS.

### Updates

Shu looks for a new version once a day, or when you press **Settings → Check for updates**. On
Android it downloads and installs it for you. On Linux and Windows it swaps in the new version
and restarts, unless it can't write to its own folder, in which case it opens the download page.
On iOS, updates come through your sideloading app.

### Playback stops with the screen off?

Your phone's battery saver is probably cutting Shu off. This is common on Xiaomi, Samsung and
Huawei. Set Shu's battery usage to **Unrestricted** (on Xiaomi: Settings → Apps → Shu → Battery
saver → No restrictions).

## Getting started

### Your own audiobooks

Open **Library → Add audiobooks**.

- **Android**: pick the files of a book, or several M4B files (one per book). Shu keeps its own
  copy, so you can delete the originals; removing the book from Shu deletes the copy.
- **Linux and Windows**: pick a folder, and every folder of audio files inside it becomes a
  book (`CD 1`, `CD 2` and so on count as one). Or pick files. Nothing is copied or moved.

Titles, authors, covers and chapters come from the tags. A `cover.jpg` or `folder.jpg` next to
the files is used as the cover. If something comes out wrong, use **Edit details** in the
book's menu.

### Audiobookshelf and Jellyfin

Open **Addons → Add**, pick your server and sign in with the address you use in the browser,
for example `192.168.1.10:13378` or `https://books.example.org`. Each audiobook library becomes
a row on Home and shows up in search. On Jellyfin, audiobooks need to be in a library of the
"Books" type.

### Extensions

Open **Addons → Add → Extension or repository** and paste a link, either to one extension (a
`.js` file) or to a repository (an `index.json`), where you choose which ones to install. For a
repository on GitHub, use the **Raw** link to `index.json`:
`https://raw.githubusercontent.com/<user>/<repo>/main/index.json`.

There are two kinds:

- **Catalogs** fill Home with books to explore and tell you about them: narrator, length,
  rating, series.
- **Sources** provide the audio. Press Play on a catalog book and Shu asks your sources for
  matching versions and starts the best one.

Settings open right after installing and stay on your device. Shu checks for extension updates
once a day but never installs them on its own: a dot on the Addons tab tells you, and
**Update** (or **Update all**) installs them.

Shu doesn't host, index or link to any content. What you can play depends on the extensions you
install.

<details>
<summary>About torrents</summary>

Some extensions play torrents. Shu does that with [TorrServer](https://github.com/YouROK/TorrServer)
(GPL-3.0), which ships with the app and only runs while it's needed. These extensions show a
warning before you install them: your device connects directly to other people sharing the
book, so they can see your IP address.

</details>

<details>
<summary>The mini player on Wayland</summary>

Wayland doesn't let apps keep themselves on top or choose where they go. While it's small the
window is titled "Shu mini player", so you can add a rule for it in your compositor's settings
(float, pin, size, position).

</details>

## Writing extensions

Extensions are plain JavaScript that runs on the device, so there's no server to set up. See
[docs/EXTENSIONS.md](docs/EXTENSIONS.md). Addons that run on a server are supported too, see
[docs/PROTOCOL.md](docs/PROTOCOL.md).

## Contributing

Bug reports and pull requests are welcome. [CONTRIBUTING.md](CONTRIBUTING.md) explains how to
build Shu and run the tests.

## License

Shu is free software under the [GNU General Public License v3.0](LICENSE) or any later version.
The downloads include [TorrServer](https://github.com/YouROK/TorrServer), also GPL-3.0, whose
source is on its page; `tool/torrserver.sh` names the exact release. Book titles are set in
[Literata](https://github.com/googlefonts/literata), under the SIL Open Font License
([assets/fonts/OFL.txt](assets/fonts/OFL.txt)).
