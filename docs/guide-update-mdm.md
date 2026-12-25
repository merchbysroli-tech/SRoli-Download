# How do I update SRoli Download?

[← Back to docs index](README.md)

## Steps

1. Check your version under **Help → About SRoli Download**.
2. Open the [SRoli Download releases page](https://github.com/merchbysroli-tech/SRoli-Download/releases).
3. Download the newer preview for your system and [verify the SHA-256 checksum](getting-started.md#verify-your-download).
4. Close SRoli Download, then install or replace the application. For a portable copy, keep its
   `data` folder.

## Manual preview updates

Automatic installation requires a release whose checksums are signed with SRoli Download’s
configured release key. Preview builds use manual installation.

## Which version do I have?

**Help → About SRoli Download** shows it.

## "Too many requests from your network"

SRoli Download asks GitHub for the newest version, and GitHub answers a limited number of such questions an hour for each internet address. On a network many people share, others can use them up; SRoli Download then reads GitHub's release pages instead. If GitHub refuses those too, try again in an hour, or from another network.

## Updating the video helpers

SRoli Download updates yt-dlp, ffmpeg and the other helpers separately from the app: see [Why can't SRoli Download download a YouTube video?](guide-youtube-video-fails.md#2-update-yt-dlp).

## Next steps

- [Updates, in detail →](troubleshooting.md#updates)
- [How do I move SRoli Download to a new computer? →](guide-move-to-new-computer.md)
- [Releases and what changed →](https://github.com/merchbysroli-tech/SRoli-Download/releases)
- [All how-to guides →](how-to.md)
