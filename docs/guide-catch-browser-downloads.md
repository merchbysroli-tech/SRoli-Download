# Tutorial: catch downloads from your browser

[← Back to docs index](README.md)

Set up the extension once, and every download link you click in Firefox, Chrome, Edge, Brave, Opera, Vivaldi or Helium goes to MDM.

## Before you start

On Windows, MDM must be installed with the setup, with **Set up browser integration (Chrome, Edge, Brave, Firefox)** ticked. It is ticked by default. If you're not sure, run the setup again. A portable copy can't do this. On Linux and macOS, start MDM once: it sets browser integration up itself.

MDM's **Add SRoli Download to your browser** window, which opens at each start until a browser's extension has reached MDM, does the steps below for you: **Add the extension** opens the store's page in that browser.

Once it is set up, a download link goes like this:

<!-- steps -->

1. ![Download File Info in MDM for a file clicked in the browser](images/help/catch-file-info.webp)
   *Click a download link in the browser: Download File Info opens in MDM.*
2. ![The progress window of a download coming in over several connections](images/help/catch-progress.webp)
   *Start Download: the progress window shows it coming in.*
3. ![Download complete, with Open, Open with..., Open folder and Close](images/help/catch-complete.webp)
   *Download complete: Open the file, or Open folder.*

## In Firefox

The preview bundles an unsigned extension. See [Firefox setup](browser-integration.md#firefox)
to load it temporarily, then try downloading a ZIP or another file.

## In Chrome, Edge, Brave, Opera or Vivaldi

Follow [Chromium setup](browser-integration.md#chrome-edge-brave-opera-and-vivaldi) to load the
extension bundled with SRoli Download.

## Without the store

1. Open the browser's extensions page and turn on **Developer mode**.
2. Choose **Load unpacked** and select the bundled Chromium folder.
3. Confirm that **SRoli Download** appears and is enabled.
4. Click a file download link. When **Download File Info** opens, choose **Start Download**.

## Choose what MDM takes

- **Which file types:** **Options → File types → Automatically start downloading the following file types**. Add or remove types, separated by spaces.
- **Sites to leave alone:** **Options → File types → Don't start downloading automatically from the following sites**. Add the site's name, for example `example.com`: it covers `www.example.com` and the site's other subdomains, and the files its pages link to on another server.
- **One browser only:** **Options → General → Capture downloads from the following browsers**. Untick the ones MDM should leave alone.

![Options, File types: the file types MDM takes from the browser, and the sites it leaves alone](images/help/catch-file-types.webp)
*1 the file types MDM takes, 2 the sites it leaves to the browser.*

Everything MDM doesn't take stays with the browser.

## Download a link the browser would open

Links to a PDF or a video file, which the browser would open itself, go to MDM too when their type is listed. To leave one to the browser, hold **Alt** while clicking it: the browser opens it as a plain click would. Any other link: right-click it and choose **Download with SRoli Download**, which takes any type.

## Next steps

- [Browser integration in detail (Firefox, private windows, what is sent) →](browser-integration.md)
- [If the browser doesn't hand downloads over →](troubleshooting.md#the-browser-doesnt-send-downloads-to-mdm)
- [Download overnight →](guide-download-overnight.md)
