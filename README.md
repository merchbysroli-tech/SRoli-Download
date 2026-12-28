<p align="center">
  <img src="docs/images/sroli-banner.webp" width="100%" alt="SRoli Download for Windows, macOS and Linux">
</p>

<p align="center">
  Manage direct links, browser downloads and torrents in <strong>SRoli Download</strong>.<br>
  Resume files, limit bandwidth and schedule queues.
</p>

<p align="center">
  <a href="#download"><strong>Download</strong></a> &nbsp;·&nbsp;
  <a href="#screenshots">Screenshots</a> &nbsp;·&nbsp;
  <a href="docs/README.md">User guide</a> &nbsp;·&nbsp;
  <a href="#build-from-source">Build</a>
</p>

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/images/sroli-download-desktop-dark.webp">
  <img width="100%" src="docs/images/sroli-download-desktop.webp" alt="SRoli Download on Linux with six finished downloads and three active transfers showing speeds and time remaining">
</picture>

## Download

Open [**Releases**](https://github.com/merchbysroli-tech/sroli-download/releases) and expand **Assets**.
The [0.6.1 preview](https://github.com/merchbysroli-tech/SRoli-Download/releases/tag/v0.6.1) includes both Mac disk images.

| System | Package and installation |
| --- | --- |
| Windows x64 | Run the [installer](docs/getting-started.md#install-with-the-setup) ending in `setup.exe`, or extract the [portable ZIP](docs/getting-started.md#use-a-zip-copy). |
| Mac · Apple silicon | Open `macos-arm64.dmg` and drag the app to Applications. |
| Mac · Intel | Open `macos-x86_64.dmg` and drag the app to Applications. |
| Linux x64 | [Build locally](#build-from-source) or [run the workflow](https://github.com/merchbysroli-tech/SRoli-Download/actions/workflows/preview.yml) with **linux** selected. |

Before installing, compare your file with the [SHA-256 checksums](docs/getting-started.md#verify-your-download) in Assets.
Windows setup files have no Authenticode signature. The Mac builds use ad hoc signatures and have not been notarized by Apple.
See [updates from inside the Windows app](docs/guide-update-mdm.md#update-from-the-app-on-windows).

## Getting started

1. Copy a direct link to a file and choose **Add URL** in SRoli Download.
2. Check the address, click **OK** and choose a destination folder.
3. Choose **Start Download** to begin now or **Download Later** to add the file to a queue.

For browser downloads on Windows, use the installer with **Set up browser integration** selected.
Then [load the bundled extension in your browser](docs/browser-integration.md#set-it-up).

## Screenshots

<table>
  <tr>
    <td width="50%" valign="top">
      <a href="docs/screenshots.md#transfer-progress"><picture>
        <source media="(prefers-color-scheme: dark)" srcset="docs/images/sroli-progress-dark.webp">
        <img src="docs/images/sroli-progress.webp" width="100%" alt="Transfer progress showing the speed, time remaining and progress of each connection">
      </picture></a>
    </td>
    <td width="50%" valign="top">
      <a href="docs/screenshots.md#scheduler"><picture>
        <source media="(prefers-color-scheme: dark)" srcset="docs/images/sroli-scheduler-dark.webp">
        <img src="docs/images/sroli-scheduler.webp" width="100%" alt="Scheduler with start and stop times for the main download queue">
      </picture></a>
    </td>
  </tr>
  <tr>
    <td><strong>Transfer progress</strong><br>Check whether a file can resume before you pause it.</td>
    <td><strong>Scheduler</strong><br>Choose when a queue starts and stops.</td>
  </tr>
</table>

[View all four screens in light and dark mode →](docs/screenshots.md)

## Features

- **[Resume a download](docs/guide-resume-broken-download.md)** from the saved portion when the server supports it.
- **[Schedule a queue](docs/queues-and-scheduler.md)** to run overnight or limit how many downloads run at once.
- **[Control bandwidth](docs/connections-and-speed.md)** to leave room for calls and streaming.
- **[Open torrents and magnet links](docs/torrents.md)** and choose which files to keep.
- **[Automate transfers](docs/command-line.md)** with the command line or the local API.

## Build from source

Install Rust 1.98 or newer, a C/C++ toolchain, CMake and libclang.
On Windows, use the MSVC toolchain and install NASM. See the [desktop build workflow](.github/workflows/preview.yml) for platform dependencies.

```sh
git clone https://github.com/merchbysroli-tech/SRoli-Download.git
cd SRoli-Download
cargo build --locked --release -p mdm-app -p mdm-cli -p mdm-nmhost -p mdm-mcp
```

Run `target/release/srolidownload` on macOS or Linux, or `target/release/srolidownload.exe` on Windows.
For Android, follow the [separate build guide](android/README.md).

## Repository guide

| Area | Start here |
| --- | --- |
| Desktop | [Interface](crates/app/) · [Download engine](crates/engine/) · [Command line](crates/cli/) |
| Integrations | [Browser extension](extension/) · [Native helper](crates/nmhost/) · [Android](android/) |
| Documentation | [User guide](docs/README.md) · [Architecture](docs/ARCHITECTURE.md) · [Release process](RELEASING.md) |
| Support | [Troubleshooting](docs/troubleshooting.md) · [Report a bug](https://github.com/merchbysroli-tech/SRoli-Download/issues/new/choose) · [Security](SECURITY.md) |

Licensed under [GNU GPL v3 or later](LICENSE). See [attribution and third-party notices](ATTRIBUTION.md).
