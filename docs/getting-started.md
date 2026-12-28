# Getting started

[← Back to docs index](README.md)

Choose the [Windows installer or portable ZIP](#choose-a-download), check [which Mac you have](#on-a-mac)
or [build for Linux](#on-linux). The [screenshot gallery](screenshots.md) shows the desktop interface.

## Choose a download

Open [Releases](https://github.com/merchbysroli-tech/SRoli-Download/releases) and expand **Assets**.
Replace `<version>` below with the version shown there. For macOS, use the
[0.6.1 preview](https://github.com/merchbysroli-tech/SRoli-Download/releases/tag/v0.6.1).

| System | Package |
| --- | --- |
| Windows x64 | `SRoliDownload-<version>-setup.exe` or `SRoliDownload-<version>-portable.zip` |
| macOS with Apple Silicon | `SRoliDownload-<version>-macos-arm64.dmg` |
| macOS with Intel | `SRoliDownload-<version>-macos-x86_64.dmg` |

### Verify your download

Save the checksum list from the same preview as your package. Open a terminal in the folder
where you saved the files.

**Windows PowerShell** · Replace the example filename with the installer or ZIP you downloaded.

```powershell
Get-FileHash .\SRoliDownload-0.6.1-setup.exe -Algorithm SHA256
```

Compare the result with the matching filename in `SHA256SUMS.txt` (named `SHA256SUMS-windows.txt` for 0.6.1).

**macOS Terminal** · For an Intel Mac, replace `arm64` with `x86_64`.

```sh
shasum -a 256 SRoliDownload-0.6.1-macos-arm64.dmg
```

Compare the result with the matching filename in `SHA256SUMS-macos.txt`.
If the hashes differ, stop and download the files again. A match verifies that the package
matches the checksum list. It does not verify the publisher's identity.

### On Linux

Build from source using the [build instructions](../README.md#build-from-source), or run the
[desktop preview workflow](../.github/workflows/preview.yml) with the Linux option. Extract the
preview package and run `srolidownload`.

#### Uninstall on Linux {#uninstall-linux}

For an extracted preview, remove its application folder. The list and settings are in
`~/.local/share/srolidownload`. Keep that folder if you plan to use the app again.

### On a Mac

In **Apple menu → About This Mac**, check for **Chip** (Apple Silicon) or **Processor** (Intel).
Open the matching disk image and drag **SRoli Download** into **Applications**. The preview is
ad-hoc signed and awaits Apple notarization.

## Install with the setup

1. Open `SRoliDownload-<version>-setup.exe` on Windows x64. The preview installer is unsigned.
2. Choose your install folder and any optional tasks, including browser integration.
3. Start **SRoli Download**. If you use a browser extension, follow the
   [browser integration guide](browser-integration.md).

### Uninstall

In Windows **Settings → Apps**, find **SRoli Download** and choose **Uninstall**.

## Use a zip copy

Extract the portable ZIP into a writable folder, then run `srolidownload.exe`. The `data`
folder beside the executable holds the download list and settings for that copy. See
[Portable mode](portable.md) for browser and data-folder details.

## First start and the language

On its first start SRoli Download opens one **Welcome to SRoli Download** window that walks you
through what it needs, a step at a time: the steps are named on top, **Back** and **Next** move
between them, and **Finish** on the last one closes it. Each step can be passed with **Next**
without doing anything, **Close** or the window's × ends the setup at any step, and once it is
finished or closed it doesn't come back: everything in it stays in the menus. Steps that aren't
needed are left out.

1. **Language.**
   - **Installed with the setup:** SRoli Download starts in the language you chose in the setup, and this
     step is left out.
   - **Otherwise:** the list of languages, each with its flag and its own name. Click yours: the
     window switches to it at once, right to left for Arabic, Hebrew, Persian and Urdu.

   You can change it at any time in **View → Language**. More in [Languages](languages.md).

   ![The first start's setup at its Language step: every language with its flag, its own name and its English name](images/help/first-language.webp)
   *Pick your language. View → Language changes it later.*

2. **Video helpers** (below).
3. **Browser extension**: each browser SRoli Download found, with **Add the extension** for it, as in
   [Browser integration](browser-integration.md#set-it-up). Left out when a browser's extension
   already reached SRoli Download, or in a portable copy.

## The video helpers

The setup's second step offers SRoli Download's free video helpers: **yt-dlp**, which finds the video on a
page, **ffmpeg**, which joins its picture and sound (the Windows installer bundles it),
and **Node.js**, which YouTube needs, when your computer has no JavaScript runtime. Each says
whether it is already there; one that isn't has its own **Install** button, and **Yes, download
them (recommended)** gets every one that is missing. They download in the background, about
100 MB, once, each with its progress in its row, and go on if you close the window. Nothing is
downloaded until you press one. **Next** leaves them for later: the video window offers them when
you first need them. The step is left out when they are all there. More in [Videos](video.md).

![The setup's Video helpers step: yt-dlp and ffmpeg, each with its Install button, and Yes, download them (recommended)](images/help/first-helpers.webp)
*Install one, or download them all at once; Next leaves them for later.*

## The main window

![The main window: the menu bar, the toolbar, the categories on the left and the download list on the right](images/help/main-window.webp)
*1 the menu bar, 2 the toolbar, 3 the categories, 4 the download list.*

From top to bottom:

- **Menu bar.**
  - **Tasks** — add downloads, torrents, magnet links, batch downloads and videos from a page; **Torrent settings**; **Link grabber**; **RSS feeds**; show the drop target; import and export the list; exit.
  - **File** — the selected download: **Stop Download**, **Remove**, **Download Now**, **Redownload**.
  - **Downloads** — **Pause All**, **Stop All**, **Delete All Completed**, **Delete Missing**, **Find**, the **Scheduler**, queues, the **Speed Limiter** and **Options**.
  - **View** — show or hide the categories, **Mini mode** ([a small window of the running downloads](#mini-mode)), sort the list (**Arrange files**), **Dark Mode support**, **Always dark**, **Theme**, **Interface size** (every window larger, 100 % to 200 %; **Ctrl +**, **Ctrl −** and **Ctrl 0** too), **Font** (the interface's own font file and text size, apart from **Interface size**), **Text** (Windows: smooth or classic letters), **Draw with** (OpenGL, or Direct3D on Windows, Vulkan on Linux, Metal on macOS; **Software** on Windows and Linux, for a graphics driver that draws SRoli Download wrongly) and **Language**.
  - **Help** — guides, keyboard shortcuts, bug reports, updates and version information.
- **Toolbar.** **Add URL**, **Add Torrent**, **Resume**, **Stop**, **Stop All**, **Delete**, **Delete Completed**, **Delete Missing**, **Options**, **Scheduler**, **Start Queue**, **Stop Queue**. The small arrow next to **Add Torrent**, **Start Queue** and **Stop Queue** opens more choices.
- **Categories** (left). Choose what the list shows: **All Downloads**, **Unfinished**, **Finished** and **Queues**, each with its categories. Drag the gap between the pane and the list to make it wider.
- **Download list** (right). One row per download. See [The download list](download-list.md).

## Dark mode

SRoli Download follows your system: when Windows (or your desktop's light/dark preference on Linux and macOS) is set to dark mode, so is SRoli Download. To keep SRoli Download light whatever the system does, turn off **View → Dark Mode support**. To keep it dark whatever the system does, for example on a desktop that reports no preference, turn on **View → Always dark**.

![The View menu open, with Dark Mode support and Always dark](images/help/view-dark-mode.webp)
*1 Dark Mode support follows the system; 2 Always dark keeps SRoli Download dark.*

## Themes

**View → Theme** changes SRoli Download's look at once, keeping its layout:

- **Classic**: SRoli Download's own look, the default.
- **Native**: your system's colours. Windows' accent colour (Settings → Personalization →
  Colors) and, when it is on, its contrast theme; the desktop's accent colour and its higher
  contrast setting on Linux (GNOME 47 and later, KDE Plasma); the accent colour on macOS. It
  follows them when you change them.
- **High contrast**: black and white, a bright accent, every edge drawn, text at 7:1 or more.
- **Metro**: Windows 8's flat look: square corners, flat buttons and boxes, a coloured title bar
  with the title centred (on Windows, where SRoli Download draws it), and one-colour icons (Microsoft's
  Fluent UI System Icons).
- **Adwaita**: GNOME's look: round corners, flat grey buttons, a rounded focus ring, GNOME's
  check boxes, a header bar with the title in bold and round buttons (on Windows, where SRoli Download
  draws it), and GNOME's Adwaita icons, in colour for files and categories, one colour in the
  toolbar.
- **Breeze**: KDE Plasma's look: rounded corners, buttons and boxes that take the accent's edge
  under the pointer or when focused, KDE's check boxes and focus frame, KDE's title bar with the
  title centred and round buttons (on Windows, where SRoli Download draws it), and KDE's Breeze icons.
- **Luna**: Windows XP's look: buttons shaded from white with an orange glow under the pointer,
  green ticks, square text boxes, progress in green blocks, a deep blue title bar with the title
  in bold (on Windows, where SRoli Download draws it), and colourful icons drawn for SRoli Download in that manner.
- **Aero**: Windows 7's look: glossy buttons that turn light blue under the pointer, quiet check
  boxes, a glossy green progress bar, a glassy title bar with the title on a soft glow (on
  Windows), and glossy icons drawn for SRoli Download in that manner.
- **Aqua**: Mac OS X's look: gel buttons round at the ends (the default one blue), glossy check
  boxes, a blue focus ring, a blue gel progress bar, a grey title bar with small round buttons
  (on Windows), and icons drawn for SRoli Download in that manner.
- **Emerald**: a white canvas with one near-black ink and a ladder of
  neutral greys for structure, emerald fills that always carry near-black text rather than white,
  6-point corners on every control, and Metro's one-colour icons.

![View → Theme open: Classic, Native, High contrast, Metro, Adwaita, Breeze, Luna, Aero, Aqua and Emerald, and Open themes folder](images/help/view-theme.webp)
*View → Theme switches at once, keeping the layout.*

<!-- pictures -->

- ![The main window's toolbar and categories in the Classic theme](images/help/theme-classic.webp)
  *Classic*
- ![The main window's toolbar and categories in the High contrast theme](images/help/theme-high-contrast.webp)
  *High contrast*
- ![The main window's toolbar and categories in the Adwaita theme](images/help/theme-adwaita.webp)
  *Adwaita*
- ![The main window's toolbar and categories in the Breeze theme](images/help/theme-breeze.webp)
  *Breeze*

Each has a light and a dark side: **Dark Mode support** and **Always dark** choose between
them as before. Theme files you put in the themes folder (**View → Theme → Open themes folder**)
are listed there too, and so are Base16 and pywal colour schemes (**View → Theme → Add a theme
file…**; **pywal** follows `wal` as it runs): [Themes](themes.md) says where that folder is, what
a theme file holds (`inherits`, colours, sizes, control shapes, icons), how a scheme's colours are
used, and how to make and share one.

## The tray icon

Closing the main window doesn't quit SRoli Download. It hides in the notification area, and downloads, queues and schedules carry on. To make closing quit (a portable copy's folder can then be deleted), untick **Options → General → Keep running when closing the window**. If there is no icon for SRoli Download at all — not in the notification area, nor behind the ^ hidden icons — the window minimizes to the taskbar instead, so downloads continue and there is a way back. An icon behind ^ can be clicked to bring the window back, and starting SRoli Download again always does. On macOS the Dock icon stays visible by default. To hide it as well, enable **Options → General → Hide the Dock icon when closing the main window**. Reopening the main window restores the Dock icon. If macOS cannot place the menu bar icon, the Dock provides a way back. **Cmd+Q** quits SRoli Download.

On macOS, **Options → General → Launch SRoli Download on startup** starts SRoli Download in the menu bar when you sign in, with its main window hidden. Turn the option off to skip the login launch.

On macOS, right-click the menu bar icon and choose **Open SRoli Download** or a running download. Each download shows its file name and, when the total size is known, its percentage. Choosing a download opens its progress window and keeps the main window hidden if you closed it. Download complete can appear there too, according to your completion dialog and snooze settings.

On Linux this needs a tray, which most desktops have (KDE Plasma, Xfce, Cinnamon, Ubuntu's GNOME or GNOME with the AppIndicator extension, waybar's tray). On a desktop without one (some tiling window managers), closing the window quits SRoli Download, since there would be nowhere to bring it back from.

On KDE Plasma and GNOME the icon takes the panel's colour, light on a dark panel and dark on a light one, like the other icons there. It comes with the .deb and .rpm packages. The AppImage, the tar.gz (until you copy its `srolidownload-symbolic.svg` into `~/.local/share/icons/hicolor/scalable/apps/`), a Flatpak and other desktops show SRoli Download's colour icon.

![SRoli Download's icon in the top bar of Ubuntu's GNOME, its menu open: Open SRoli Download, Add new download, Add batch download, Downloads in progress, Speed Limiter, Scheduler, the main queue, Options and Exit](images/tray-linux.webp)
*The tray icon's menu on Ubuntu's GNOME.*

- Click the tray icon to see what is downloading: a small panel over the icon lists each running download with its progress bar, how far it is (its share, how much has come of how much), its speed and the time left, and the progress window's **Pause** (then **Resume**; **Stop and save** for a live stream being recorded) and **Cancel** beside it. **Open SRoli Download** at its bottom brings the window back. Its **×**, **Esc**, a click elsewhere or another click on the icon closes it.
- Double-click the tray icon to bring the window back straight away (Windows).
- Right-click it for **Mini mode** (below), **Add new download**, **Add batch download**, **Downloads in progress**, **Speed Limiter**, **Scheduler**, the main download queue, **Options** and **Exit**.
- On Windows and Linux, **Downloads in progress** lists the running downloads. On macOS they are at the top of the menu. Choose one to see its progress window.
- **Options → General → Show downloads when the notification area icon is clicked** is ticked in a new copy of SRoli Download. Untick it and a click on the icon brings the window back (or hides it there while it is in front), as it did before the panel. An installation set up before the panel keeps that click: tick it to have the panel.
- On Linux the panel depends on the desktop's tray. KDE Plasma and Xfce send SRoli Download the click, so the panel opens beside the icon. GNOME's AppIndicator extension may open the icon's menu on a left click instead, or send no place for the click: the panel then opens at the top right of the screen, under GNOME's top bar. In a native Wayland session the compositor decides where the panel goes and may not give it the focus, so a click elsewhere doesn't close it there: use its **×** or click the icon again. If the panel doesn't suit your desktop, untick the option above.

Minimize hides the main window there too, while **Minimize to the notification area** is on in **Options → General**. It is on by default; where the tray has no icon, Minimize sends the window to the taskbar instead.

A download's progress window can go there as well, with its Minimize or with its **Hide to the notification area** button: a short dash with an arrow down to the corner.

On Windows that button is in the window's title bar, left of Minimize, and in the title bar's menu (Alt+Space). On Linux and macOS it's at the end of the tab row.

To bring the window back, double-click the download in the list, choose its name in the macOS menu bar, or choose it under **Downloads in progress** on Windows and Linux.

To quit, choose **Tasks → Exit**, press **Cmd+Q** on macOS, or choose **Exit** in the tray menu.

## Mini mode

Mini mode is a small window of the running downloads that stays open while the main window is hidden in the notification area. Open it with **View → Mini mode** or **Mini mode** in the tray icon's menu (the menu bar icon's on macOS). It doesn't replace the main window: both can be open, and mini mode stays when you hide the main window.

- Each running download has a row with its name, its progress bar, how far it is (its share, how much has come of how much), its speed and the time left, with **Pause** (then **Resume**) and **Cancel** beside it. A download paused there stays in the list, with **Resume**, until it is resumed, cancelled or finished. Rows are added and removed as downloads start and stop; when more run than the window has room for, the line under them says how many more.
- **Open SRoli Download** at its bottom brings the main window back. Mini mode stays open.
- Drag its title to move it, and its bottom-right corner to make it larger or smaller. SRoli Download remembers where it was, its size and whether it was open, for the next start.
- It stays on top of other windows. To let other windows cover it, untick **Stay on top** in its menu: right-click it, or click its **⋯** button. **Mini mode** in the tray icon's menu then brings it to the front.
- Its **×**, or **Close mini mode** in its menu, closes it. SRoli Download keeps running where it was (in the notification area while the main window is hidden there). **View → Mini mode** closes it too.

The tray icon's panel (a click on the icon) and mini mode list the same rows. The panel opens over the icon and closes again as soon as you click elsewhere; mini mode is a window that stays until you close it.

On Linux in a native Wayland session the compositor decides where windows go, so mini mode opens where the compositor puts it rather than where you left it (its size is remembered). Mini mode isn't part of the Android app.

## The Help menu {#help-menu}

- **Help contents** opens these help pages on the website, in SRoli Download's language when the website has it; **Tutorials**, **Scheduler and queues** and **Video downloads** open those pages.
- **Keyboard shortcuts** lists every key the main window answers ([Keyboard shortcuts](keyboard-shortcuts.md)).
- **SRoli Download Home Page** opens the project help link.
- **Report a problem** opens a new issue on GitHub with your version, system and how SRoli Download was installed filled in.
- **Check for updates...** checks now; **Check for updates at every start** is in that window ([Updates](troubleshooting.md#updates)).
- **Statistics...** shows what SRoli Download has downloaded for you ([Statistics](download-list.md#statistics)).
- **About SRoli Download** shows the version you have.
- **Tell a friend** prepares a short description of the app to share.

## Where SRoli Download keeps its data

The download list and settings are in `%APPDATA%\srolidownload` (`downloads.json`); on Linux in `~/.local/share/srolidownload`, on a Mac in `~/Library/Application Support/srolidownload`. A portable copy keeps them in its `data` folder instead. Downloaded files go to your **Downloads** folder, sorted into a folder per category; you can change that in **Options → Save to**.

The installed desktop app prepares missing category folders on its first start and when you add
a category, without waiting for a download. It follows the folders configured in **Options → Save
to**, including custom categories, and skips deleted categories. Existing files are kept. If a
folder cannot be created, SRoli Download reports the error once (a drive that isn't connected, say) and not again at every start; other
categories are still prepared, and a download makes its folder when it saves there. Updating from
an earlier version creates nothing: only a first start does. Portable copies, headless runs and Android keep creating folders when their
downloads need them.

## Next steps

- [Download your first file →](guide-first-download.md)
- [Send browser downloads to SRoli Download →](browser-integration.md)
- [Learn the download list →](download-list.md)
