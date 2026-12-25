# SRoli Download

<img src="docs/images/logo.png" alt="SRoli Download icon" width="96">

SRoli Download is a download manager for files, torrents and video. It supports resumable downloads,
queues and browser integration. This preview is based on Mister Download Manager v0.6.1 (commit `1783656c2da093d0f402bed3969c61a1152c1b0f`).

## Preview builds

The **SRoli Download desktop preview** GitHub Actions workflow builds Windows, Linux and macOS
preview binaries and browser add-ons. The **Android release** workflow produces unsigned Android
artifacts. Both workflows run on demand. [SRoli Download releases](https://github.com/merchbysroli-tech/sroli-download/releases)
is the destination for builds that have passed verification and are ready to distribute.

Build on desktop with Rust 1.98 or newer, a C/C++ toolchain, CMake and libclang:

```sh
cargo build --locked --release -p mdm-app -p mdm-cli -p mdm-nmhost -p mdm-mcp
```

The output executable is `target/release/srolidownload` (`srolidownload.exe` on Windows).
See [Android build instructions](android/README.md) for the Android SDK and NDK requirements.

## Project ownership and release signing

SRoli has its own application identifiers, profile, installer identity, browser native messaging
host and GitHub release feed. SRoli's in-app release installer requires a signature from a public
key compiled in through `SROLI_RELEASE_PUBLIC_KEY`. Preview builds with no configured key cannot
install an in-app update. Automatic crash uploads require a configured relay. The release notes
and versioned source can be accessed through GitHub Releases once published.

Dependencies are pinned in `Cargo.lock`. Some are hosted under the original maintainer's GitHub
account. The inherited Windows packaging scripts also reference pinned, separately distributed
helper builds. Verify those dependencies as part of release preparation.

## Licence

GNU General Public License v3 or later. SRoli Download contains modified source from
[Mister Download Manager](https://github.com/anefzaoui/misterdownloadmanager), copyright
2026 Ahmed Nefzaoui and contributors. See [LICENSE](LICENSE) and [ATTRIBUTION.md](ATTRIBUTION.md).
