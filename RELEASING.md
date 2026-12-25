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

## In-app updates

The desktop updater verifies the checksums with SRoli Download’s embedded release public key. Build
with `SROLI_RELEASE_PUBLIC_KEY` and sign the release checksum list with the matching signing
identity before offering automatic installation. Preview updates can be installed manually.
