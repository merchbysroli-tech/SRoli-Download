# Releasing SRoli Download

The application version comes from the workspace package version in `Cargo.toml`. Run
`python tools/release/version.py check` before starting a build.

## Desktop previews

1. Run **SRoli Download desktop preview** in GitHub Actions and select the platforms to build.
   Windows x64 produces a setup executable and a portable ZIP. macOS produces separate Apple
   Silicon and Intel disk images.
2. Check the Windows download smoke test and the macOS disk image verification in the build run.
3. Create a private pre-release draft and run **Attach desktop preview to release draft** with its
   tag, the build run ID, and the platform that passed verification. Windows and macOS may be attached separately.

Windows preview installers are unsigned. Mac previews are ad-hoc signed. A public, signed release
requires the project's Windows code-signing identity and Apple Developer ID and notarization setup.

## Android

See the [Android release instructions](android/RELEASING.md) for the APK and AAB packaging workflow
and signing steps.

## Desktop releases and in-app updates

When a newer version in `Cargo.toml` reaches `main`, GitHub Actions builds the Windows x64
installer and ZIPs plus Apple Silicon and Intel Mac disk images. The workflow runs the Windows
download smoke test and verifies both packaged Mac apps. It signs a single checksum list and
publishes all files together. The app checks public releases under **Help → Check for updates**.

### Configure signing once

Install [GitHub CLI](https://cli.github.com/) and [GnuPG](https://gnupg.org/download/). On Windows, run
these commands in Git Bash from the checkout, using the repository owner's GitHub account.

```sh
gh auth login
bash tools/release/setup-windows-key.sh
```

The script provisions the signing key as the `SROLI_RELEASE_PRIVATE_KEY` Actions secret and the
matching verification key as the `SROLI_RELEASE_PUBLIC_KEY` Actions variable. Keep a secure backup
of the original key in your GPG keyring. Installed apps trust the public half of this key, so use
the same key for subsequent releases. If the setup stops after it prints the key's fingerprint,
pass that fingerprint to the script on retry.

### Publish an update

1. Increase the version with `python tools/release/version.py set 0.7.2` (use the next version
   for each release). Commit `Cargo.toml` and `Cargo.lock` with the intended changes and push to `main`.
2. Open [Publish SRoli Download for Windows and macOS](https://github.com/merchbysroli-tech/SRoli-Download/actions/workflows/windows-release.yml)
   to see the result. You can run it manually from `main` after configuring the keys or to retry.
3. Install a build with the verification key once. Windows x64 packages include it from 0.6.2
   and Mac disk images from 0.7.1. Use **Help → Check for updates → Update now** for later releases.
   For an unpacked Chromium extension, use **Reload** in the browser after the app updates.

`SHA256SUMS.txt.sig` authenticates the update inside SRoli Download. Windows Authenticode signing
and Apple Developer ID signing and notarization are separate.
