<div align="center">
  <img src="docs/images/logo.png" alt="SRoli Download logo" width="112">
  <h1>SRoli Download</h1>
  <p>A download manager for files, torrents, and browser links.</p>
  <p>
    <a href="#download"><strong>Download</strong></a> ·
    <a href="#features">Features</a> ·
    <a href="#getting-started">Getting started</a> ·
    <a href="#build-from-source">Build from source</a>
  </p>
</div>

## Download

Open [SRoli Download releases](https://github.com/merchbysroli-tech/sroli-download/releases)
and expand **Assets**. Choose the package for your computer.

| Platform | File |
| --- | --- |
| Windows x64 | `SRoliDownload-0.6.1-setup.exe` or `SRoliDownload-0.6.1-portable.zip` |
| Mac with Apple Silicon (M-series) | `SRoliDownload-0.6.1-macos-arm64.dmg` |
| Mac with Intel | `SRoliDownload-0.6.1-macos-x86_64.dmg` |
| Linux x86-64 | Build from source or run the Linux preview workflow. |

The Windows and macOS downloads are preview builds. The Windows installer is unsigned. The Mac
app is ad-hoc signed and awaits Apple notarization. Android packaging is available as a separate
[build workflow](.github/workflows/android-release.yml).

## Features

![SRoli Download 0.6.1 on Linux showing four completed sample downloads](docs/images/sroli-download-desktop.webp)

- **Downloads with resume.** Pause a transfer and continue from the saved part when the server
  supports resuming. See the speed, size, and estimated time remaining in the download list.
- **Queues and limits.** Group downloads, schedule a queue, or limit its bandwidth while you work.
- **Torrents and magnet links.** Choose which files to download and manage them alongside ordinary
  web downloads.
- **Browser integration.** Hand browser downloads to the desktop app using the bundled Chromium
  extension.
- **Media and automation.** Use the media tools with supported links, or control transfers from
  the [command line](docs/command-line.md).

## Getting started

1. **Windows** — run the setup file, or extract the portable ZIP and open `srolidownload.exe`.
   **Mac** — open the disk image and drag **SRoli Download** into Applications.
2. Open **Add URL**, paste a download link, and choose where to save the file.
3. Use **Downloads** to pause or resume a transfer. Use **Scheduler** when you want a queue to run
   at a particular time.

See the [user guide](docs/README.md) for browser setup, queues, troubleshooting, and automation.

## Build from source

Use Rust 1.98 or later, a C/C++ toolchain, CMake, and libclang.

```sh
cargo build --locked --release -p mdm-app -p mdm-cli -p mdm-nmhost -p mdm-mcp
```

Run `target/release/srolidownload` on macOS or Linux, or `target/release/srolidownload.exe` on
Windows. The [desktop preview workflow](.github/workflows/preview.yml) packages the platform
builds. See the [Android build guide](android/README.md) for the SDK and NDK setup.

## Feedback and licence

[Open an issue](https://github.com/merchbysroli-tech/SRoli-Download/issues/new/choose) with your SRoli
version, operating system, and steps to reproduce the problem. For vulnerabilities, see
[Security reports](SECURITY.md).

SRoli Download is licensed under GNU GPL v3 or later. See [LICENSE](LICENSE) and
[ATTRIBUTION.md](ATTRIBUTION.md) for copyright and third-party notices.
