# Polestar Client

A small desktop app for Windows, macOS and Linux that keeps Polestar's
addons for World of Warcraft: Forever installed and up to date, and takes
part in Polestar's crowd recording program: it uploads what the Polestar
Recorder writes so Polestar's guides and data get better (on by default; one
click stops it), and it shows exactly what it sends.

[docs/RECORDING.md](../../docs/RECORDING.md) is the contract the recording
side follows: the record kinds, the SavedVariables layout, the ack file and
the upload API, and the public list of what is never collected.

## What it does

- **Setup** only finds the game: it detects Forever installs (Windows,
  macOS, and Wine, Proton, Lutris, Bottles, Steam and Faugus prefixes on
  Linux; one World of Warcraft folder may hold more than one Forever client,
  each offered on its own) or lets you pick the folder, and says precisely
  what is wrong with a folder that is not Forever. A folder chosen earlier
  that no longer works is said to be so, with why, and the installs found are
  still offered. The client folder chosen (`…/_forever_`) is what Settings
  keeps. Then the Addons page is ready to use.
- **Sharing is on by default.** Once Setup has found the game, a player who
  never chose shares: the client turns sharing on as "Start sharing" does
  (`engine::share_by_default`) and a notice at the foot of the window says,
  once, what is shared (play data with no character, realm or account names;
  the server sees the IP address, as any website does), that it makes the
  guides and the Forever database better, where to see exactly what was sent
  (What we send, Activity), with "Got it" and "Stop sharing". It is shown
  once to players who already shared before 0.1.3 too. It never turns on for
  a player who stopped sharing (Settings' "Share my play" or the notice:
  `everShared` without `consent` in `settings.json`), nor while any account's
  Recorder file says `/psrec off` (`optout`), nor while a file can't be read
  (its opt-out is unknown). With sharing off, the Recording section's "Help
  improve Polestar's guides" page (what is shared, what never is) offers
  "Start sharing" again.
- **Explorer mode** (Settings). The Recorder's explorer mode (more about the
  game world in Forever's new zones and dungeons, docs/RECORDING.md) is on
  unless the player turns it off here. Until the switch is used the client
  writes no flag and the Recorder decides; from then on Ack.lua carries
  `PolestarRecorderExplore = true|false`, which the Recorder reads at login
  or /reload. What we send's "Never sent" tab says what explorer mode adds.
- **Connecting** (`net.rs`). Requests go out the normal way: the system's
  DNS, certificate checks and proxy. Only requests to the recording server
  fall back when that can't connect: IPv4 only; the bundled Mozilla
  certificate authorities added to the system's verifier (only after a
  certificate from an authority the system doesn't know, or where it has
  none; the system still checks revocation and distrust); a DNS-over-HTTPS
  lookup of `data.polestar.guide` / `polestar.guide` (never another name) at
  Cloudflare (1.1.1.1, 1.0.0.1) and Google (8.8.8.8), which then see the
  lookup and the PC's IP address. The first that connects is kept for the
  recording server until the next start, and Status names it. When the
  environment's proxy itself can't be reached, that one request goes without
  it (never kept). The recording server's client follows no redirects and is
  https only; GitHub's is https only. Certificates are always checked. When a
  request to the recording server, the community site or GitHub gets no
  answer, the message names the cause (`net::cause`: DNS, a refused or reset
  connection, a certificate, a timeout) and what to try.
- **Out of sight, still** (`src/lib/still.ts`, `src/lib/sight.svelte.ts`).
  Minimized, closed to the tray, or unfocused for 20 seconds, the page pauses
  every animation (`html.still` in `app.css`) and its 1-second clock; the
  decorative ones (the band's twinkle, the status light's breaths) end after
  a few cycles anyway and replay when the window comes back into sight. Only
  work in progress loops (`tests/client-still.test.js` holds the list).
- **Client updates** are looked for at launch and every 6 hours (Settings >
  About also has "Check for client updates"). One waiting shows as a banner
  in the title strip at the top of every page, "A new Polestar Client is
  ready", with "What's new" (the release's page) and **Update to
  <version>**, which downloads it, checks its signature, installs it and
  restarts the app (`src-tauri/src/update.rs`); Settings > About has the same
  button. The banner takes no room from the page and goes once the client is
  the newest. Each copy downloads the kind of file it was installed from
  (`release/latest-json.sh`): an AppImage replaces itself, a `.deb` copy
  installs the new `.deb` with `dpkg -i` after asking for the password
  (pkexec), the Windows and macOS copies run their installers.
- **A package upgrade by hand** (Linux, `sudo apt install ./<new>.deb`) puts
  the new client in place of the old one while the old one keeps running in
  the tray. Starting the client then quits the old copy and starts the new
  one, instead of bringing the old window back (`src-tauri/src/relaunch.rs`).
- **Addons** lists Polestar, Polestar Recorder and LibForeverData: the
  version installed, the newest release on
  [GitHub](https://github.com/fitzforge/polestar/releases) (Polestar and the
  Recorder from the `v*` releases' `Polestar-<v>.zip` and
  `Polestar_Recorder-<v>.zip`, LibForeverData from `lib-v*`), its changelog,
  and Install, Update, Update all, Repair and Uninstall, each showing how far
  it has got (downloading with the share received, checking, installing). Every download is
  checked against the SHA-256 GitHub publishes for it and against the
  release's `SHA256SUMS`, unpacked into a staging folder, checked for the
  folders it must hold (each with its .toc), and swapped in with the old
  folders kept as a backup until the new ones are in place (a zip over 1 GB
  unpacked, or with a name Windows treats as a device or stream, such as
  `COM1.lua` or `a.lua:x`, is refused whole). If a failed swap can't put
  every old folder back, that backup is kept as
  `AddOns/.polestar-client-backup-<time>` and the message names it; it is
  never wiped by a later install. A product only
  touches its own folders: Polestar's are `Polestar` and the `Polestar_*`
  folders whose .toc says `## Author: Polestar`, plus Polestar 0.4.2's
  walking-map folders `Polestar_Nav_R<map>_<row>_<col>` whose .toc title
  starts with `Polestar Nav [` (they had no author line), plus the 24
  folders Polestar 0.4.3 folded into others, by name whatever their .toc
  says (docs/client/sweep-0.4.3.md). Other `Polestar_Skin_*` and
  `Polestar_Layout_*` folders are skins and layouts, the example included,
  and never Polestar's. An update also removes the ones its new release no
  longer has; never another addon. A `Polestar` folder is Polestar only
  when its .toc says `## Author: Polestar` and it holds `Core/Init.lua`, as
  every release and a git checkout's `addon/Polestar` do. Any other folder
  of that name (another addon's stand-in that claims Polestar's saved data,
  say) is not taken for Polestar, whatever version its .toc gives: the page
  says "A folder named Polestar that isn't Polestar was found" and offers
  one action, **Replace with Polestar**, which moves that folder whole into
  its own `AddOns/.polestar-client-backup-<time>` (kept like the one above;
  the message names it) and installs Polestar. Until then the client writes
  nothing into it and an uninstall leaves it alone. Updates are
  looked for every 6 hours (off in Settings) and announced in the tray;
  they install by themselves only if you turn that on, and never while the
  game is running. The Stable channel offers releases, Beta pre-releases too.
  After each check (and after installing or updating Polestar, whose release
  ships the file empty) the client writes the newest Polestar releases into
  `Interface/AddOns/Polestar/ClientInfo.lua` (`src-tauri/src/clientinfo.rs`;
  releases only, whatever the channel; only when the text changes), so the
  addon's update card knows what is out and that the client can update it
  (docs/RECORDING.md "Client info"). A newest release whose notes carry
  `<!-- polestar: probe off -->` adds `probe = false`, which stops the
  addon's version probe.
- **Community** installs Community Guides players publish on
  [polestar.guide](https://polestar.guide): installed guides first, then the
  others, searchable by title and author, each with Install, Update, Remove,
  its changelog and homepage. The list is the site's guide index
  (`/api/v1/packs/index.json`, fetched by ETag with the 6-hourly update
  check), trusted only with its detached ed25519 signature
  (`index.json.sig?for=<id>`) from a key pinned in `src-tauri/src/packs.rs`:
  the SHA-256 of the exact bytes, the signature, an index no older than the
  last one accepted (kept in `packs.json`) and not past its `expires`. Two
  production keys are pinned: `polestar-1` (the live signer) and `polestar-2`
  (held offline for rotation); the signature's `keyId` picks one. The
  development site's key is trusted only by debug builds. A release build
  always takes Community Guides from polestar.guide and sends recordings to
  `https://data.polestar.guide` (`store::DEFAULT_SERVER`), whatever
  `settings.json` says: both addresses can be changed (Settings > Advanced,
  e.g. `http://localhost:3100` for the site) only in a debug build, for
  developing the site or the server. While the community site or the
  recording server is not the default (so only in a debug build), a banner
  says so on every page.
  Each guide in the index has a `uid` (fixed for that guide, never reused),
  a `publisher` (`id` and `handle`), `published` (when this version came
  out, set by the site) and `reviewed` (a moderator approved it). The index
  also lists `revoked` guides: `id`, `uid`, `versions` (exact versions, or
  `"*"` for all) and a `reason` with an `action`. A guide's `download.url`
  must be on the site's own origin (scheme, host and port); a redirect may
  not leave that origin or go from https to http. Server answers are read up
  to 64 KiB, and a `Retry-After` is held to at most 5 minutes (1 day for a
  503). A guide is installed only into a game whose Interface matches the
  guide's `toc` and with Polestar at least its `minPolestar` (otherwise the
  page says why). Its zip must match the index's SHA-256 and size (at most
  20 MB, 100 MB unpacked) and hold only what the guide compiler makes: the
  folders the index lists (`PolestarPack_<id>` and
  `PolestarPack_<id>_<locale>`), each with its `.toc`, the `.lua` files that
  TOC lists, `.tga` and `.blp` pictures and LICENSE/README texts. No `.xml`,
  no `.png`. A TOC may list only the generated files (`Pack.lua`,
  `MapFrames.lua`, `Guides.lua`; in a locale folder `Texts.lua`) and use
  only the generated `## Key:` lines (Interface, Title, Notes, Author,
  Version, Category, Group, Dependencies, LoadOnDemand, X-Polestar-*,
  X-License, X-Website, Title-/Notes-<locale>), so no SavedVariables,
  LoadWith, LoadManagers or AllowLoad. Each TOC says its guide's id
  (`## X-Polestar-Pack: <id>`, locale folders `## X-Polestar-Texts: <id>`).
  A guide writes or removes only folders that don't exist yet or already
  carry its id, swapped in like an addon with a backup; Polestar's own
  folders and every other addon are never touched. At install the client
  pins the guide's uid, publisher and folders (guides installed before this
  pin them on the first check). A different uid under the same id means the
  guide was replaced by another one: it shows as replaced and is only
  installed after you confirm. An update whose publisher or folders changed
  also asks first, naming what changed. Guide updates count in the Community
  Guides badge; Update all takes only the routine ones, and its tooltip says
  so. They install by themselves only with their own setting, "Update guides
  automatically" (off by default), and then only with the game closed, a day
  after the
  version was published, and with the same uid, publisher and folders;
  anything else is announced in
  the tray and waits for you. With any guide installed, the 6-hourly check
  fetches the index even when update checks are off (then only for its
  revocations). A guide the site revokes (its id, pinned uid
  and installed version, or every version) is turned off or removed, even
  while the game runs: turned off moves its folders to the data folder's
  `disabled/<id>/` (Restore puts them back, unless it is still revoked);
  removed deletes them. Only the guide's own folders are touched. The tray,
  the guide's page and Activity give the site's reason; a /reload or
  restart makes the game notice. With "Count my guide installs" on (off by
  default) the client tells the site `{pack, version}` after an install,
  nothing else.
- **Links.** polestar.guide's install button opens
  `polestar://install?pack=<id>` (other parameters are ignored). The client
  comes up (a running one gets the link from the new start), opens Community
  on that guide once the intro has handed over, and asks: title, author,
  version, size and the folders it will create, with Install and Cancel. It
  never installs silently; a link it can't use says why. Links are taken one
  sheet at a time (at most one every 3 seconds); the same guide's link while
  its sheet is open is ignored. The scheme is
  registered by the installers on Windows and macOS (and by the client on
  Windows), by the `.deb`'s desktop entry, and by the desktop entry an
  AppImage writes for itself (`MimeType=x-scheme-handler/polestar`, made the
  default in `mimeapps.list` unless another program already is).
- **Recording.** Every 5 seconds the client looks at each account's
  `WTF/Account/<account>/SavedVariables/Polestar_Recorder.lua` (the game
  writes it when you log out or type `/reload`), waits until the file has
  been still for 3 seconds, reads it, replaces your characters' names in its
  text fields with `$N`, drops every line of a record kind it doesn't know
  (it can't check those, so they never leave the PC), and uploads the chunks
  it has not sent yet in requests of at most 2 MiB and 256 chunks. A chunk
  over the server's caps (64 KiB of text or 4096 records) is never sent, and
  never cut short; the log says which. Before its first upload to a server (or when
  the server answers `401 unknown token`) it registers: `POST /v1/register`
  gives a challenge, the client solves its proof of work on every core
  (about 4 million SHA-256 hashes at the default 22 bits, a few seconds;
  Status shows "Setting up"), and the server answers with a token it made.
  It then records in
  `Interface/AddOns/Polestar_Recorder/Ack.lua` the highest chunk the server
  accepted or already had among the ones that request sent, per Recorder
  install, so the addon can free the space. Once sharing has been on at least
  once (`everShared` in `settings.json`: by default or by Start sharing), the
  same file carries `PolestarRecorderShare = true|false` (sharing on and not
  paused), written whenever that changes and with every ack: at the next
  login (or `/reload`) the Recorder turns itself on and says so, unless the
  player typed `/psrec off` (docs/RECORDING.md "Ack file"). A Recorder
  installed without the client stays off until `/psrec on`. **Status** says
  what it is doing (sharing on, sending, waiting for
  the game to save, can't reach the server and retrying, paused, some data
  skipped and why, or what needs your attention) and what this week's play
  added up to. While a file is still in the old format (schema 1) it offers
  to update the Recorder only when a newer one is published; with the latest
  installed it asks you to log in (or `/reload`) with it, and while no
  published Recorder records the new format yet it says the new one comes
  with the next Polestar update. **Activity** lists every upload and every
  addon change; **What we send** shows the next upload as a summary, event
  by event, and as the raw JSON, and its **Already sent** tab shows the uploads
  the server accepted in the last 8 days the same way (read from `sent.jsonl`;
  nothing is asked of the server). A chunk the server already had is not kept
  there, and Activity lists uploads older than that.
- **Settings** has sharing and pause, the addon update options, start with
  your computer, the game folder, "Delete my data from the server", the
  frame-rate overlay (Ctrl+Shift+F anywhere, or `POLESTAR_FRAME_METER=1`
  from launch, with the last intro's numbers), counting guide installs and,
  in a debug build only, folded away under Advanced, the recording server
  and community site addresses.
- **Report a problem** (Settings > About). The player says what went wrong
  and reads the report below it, as it will be sent: the client, system,
  game and addon versions, the status, the problems on screen and the last
  failures from Activity. What the client can find is replaced first, in
  what the player wrote too: the account names and folders it knows, the
  user name of a home folder, paths by their shape, e-mail addresses and
  common token forms (`src/lib/report.ts`, a test per rule in
  `tests/client-report.test.js`). It is a best effort, not a guarantee: a
  character name, or a path the client doesn't know with a space in its last
  folder, can still show, so the player reads the report before sending it.
  Copy report fits one Discord message for #bugs; Open on GitHub opens a
  new "Bug report" issue with the title, the versions and the report filled
  in. The client sends nothing itself.
- Closing the window keeps it running in the tray (Open, Pause/Resume, Quit).
- **The intro.** The window opens on a starlit intro (`index.html` holds
  its first frame, `src/lib/intro.svelte.ts` plays it) that ends with the
  Polestar star gliding into the app. It plays in full (about 5.5 s) on every
  launch and every time the window comes back from the tray, while Settings >
  General > "Play the full intro every launch" is on (the default); off, the
  first launch of a version plays it in full and later launches a short one.
  A click or any key skips it; started into the tray, it does not play. The
  window is shown once the intro's first frame exists (the page calls
  `window_ready`; `src-tauri/src/launch.rs`), or after 4 s (0.7 s coming back
  from the tray) whatever happens. The log says which intro played, when the
  window was shown and how smoothly the intro ran.
- **The window.** On Linux and Windows it has no system frame: the app draws
  its own title bar (drag anywhere along the top) and window controls
  (minimize, close to the tray). The window opens at 880×600, smaller only
  where the screen's work area is, and that size is its minimum: it can be
  made larger (a tiling window manager sizes it to its tile) but does not
  maximize (`src-tauri/src/window.rs`); macOS keeps its traffic lights over the sidebar. On
  Linux the page is drawn through WebKitGTK's DMA-BUF renderer on the GPU,
  except on NVIDIA drivers older than 560 and machines without a GPU render
  node, where it uses the shared-memory renderer (`src-tauri/src/render.rs`;
  your own `WEBKIT_DISABLE_DMABUF_RENDERER` wins). The log's first line and
  the frame-rate overlay say which. Run as an AppImage, the client adds its
  own `polestar-client.desktop` and icon under `~/.local/share` so the
  taskbar shows its icon on Wayland, and keeps that entry pointing at the
  AppImage.

## On your PC

Everything lives in the app's data folder (Settings > Open data folder):

| File | What |
|---|---|
| `tokens.json` | Per server address, the token that server gave this PC when it registered (64 hex digits), readable only by you. It is sent only to the server that made it; the server stores only its SHA-256. |
| `settings.json` | Sharing (`consent`, and `everShared`: sharing was on once, so off is the player's choice), whether the sharing notice was read, pause, the game folder, the server address. |
| `progress.json` | Per Recorder install id: the last chunk sent and the last one the server confirmed. |
| `activity.json` | The last 500 uploads. |
| `sent.jsonl` | The chunks the server accepted in the last 8 days, as they left: for the Home page's week and What we send's Already sent tab. |
| `packs.json` | Per community site (its address normalized: lowercase host, default port dropped, no trailing slash), the last guide index accepted (its bytes, signature and ETag): the Community page works offline, and an older index is never accepted after it. |
| `community.json` | Per installed guide, what it was pinned to at install (uid, publisher, folders), and the guides the site turned off or removed. |

"Delete my data from the server" calls `DELETE /v1/me`, then drops that
server's token, clears `sent.jsonl` and pauses uploads; the next upload
registers again.

## Developing

```sh
pnpm install
pnpm dev            # the window in a browser, backed by src/lib/mock.ts
pnpm tauri dev      # the real app
pnpm build          # type-check and build the frontend
cd src-tauri && cargo clippy --all-targets -- -D warnings
cargo test                                    # the installer's swap, zip-slip and version rules, the proof of work
cargo test -- --ignored live_github           # installs every addon from GitHub into a temp folder
```

In a plain browser `pnpm dev` answers the backend's commands from
`src/lib/mock.ts`; pick a state with `?state=` (`setup`, `setup-two`,
`setup-none`, `setup-problem`, `setup-saved`, `setup-scanning`, `optin`,
`home`, `running`, `registering`, `uploading`, `offline`, `paused`,
`attention`, `empty`, `update` (a Client update waiting: the banner; its
install fails after a moment, to show the retry), `notice` (the sharing
notice), `foreign` (a folder named Polestar that isn't Polestar)); addon installs there run through their phases with
made-up timing. The mock is imported only behind `import.meta.env.DEV`, so it is
not in production builds.

### The launch test

`POLESTAR_SMOKE=<seconds>` starts a built client as a launch test
(`src-tauri/src/smoke.rs`): in a fresh data folder of its own (no consent,
game folder or token, so nothing is uploaded or installed), without the
update check, the single-instance hand-over or the desktop entry. It exits 1
as soon as the window shows its fault page (`src/lib/fault.ts` reports it,
with the details on stderr), and after the given seconds 0 if the page drew its
first frame, else 1. `release/smoke.sh` runs it on a throwaway `HOME`, on a
virtual display (`xvfb-run`) when there is no display:

```sh
pnpm tauri build --no-bundle && release/smoke.sh src-tauri/target/release/polestar-client
```

Use `pnpm tauri build`, not a plain `cargo build --release`: the latter has no
frontend built in (it loads `pnpm dev`'s address) and never passes.
[.github/workflows/client-check.yml](../../.github/workflows/client-check.yml)
runs it on every pull request that touches the client, and client.yml on the
release's Linux AppImages before a draft is made.

The backend (`src-tauri/`) is its own Cargo project with its own
`Cargo.lock`, and uses the shared library
[`rust/crates/polestar-recording`](../../rust/crates/polestar-recording) by
path. The frontend is Svelte 5 with Vite and TypeScript; it follows
[docs/DESIGN.md](../../docs/DESIGN.md) (the Dusk scheme, one gold accent,
Inter, the starlit band). The glyphs, band and wordmark in
`src/assets/ui/` are PNG copies of the addon's textures in
`addon/Polestar/Media/UI/` (drawn by `tools/media/ui.js`); the Inter fonts
in `src/assets/fonts/` come from `addon/Polestar/Media/Fonts/` (SIL OFL,
`Inter-OFL.txt`). The motion system is in `src/lib/motion.ts` and
DESIGN.md's Motion section.

The app icons in `src-tauri/icons/` are made from `icons/app-icon.svg` (the
brand avatar, `docs/assets/avatar.svg`, on a rounded tile) and, for macOS,
`icons/app-icon-macos.svg` (the same inset to Apple's grid); `tray.png` is
`docs/assets/emblem.svg` at 64px:

```sh
pnpm tauri icon src-tauri/icons/app-icon.svg -o /tmp/icons            # then copy 32x32, 128x128, 128x128@2x, icon.png, icon.ico
pnpm tauri icon src-tauri/icons/app-icon-macos.svg -o /tmp/icons-mac  # then copy icon.icns
rsvg-convert -w 64 -h 64 ../../docs/assets/emblem.svg -o src-tauri/icons/tray.png
```

## Releasing

Set `version` in `package.json`, `src-tauri/Cargo.toml` and
`src-tauri/tauri.conf.json`, write the release notes in
`release/notes/<version>.md` (what's new for players, the download table, first-launch
tips; 0.1.0's is the model; 0.1.1's for a fix), then set the same `version`
on `polestar-client` in `src-tauri/Cargo.lock`, and push a tag
`client-v<version>`.
[.github/workflows/client.yml](../../.github/workflows/client.yml) builds
every platform, launches the Linux AppImages once (the launch test above;
the release stops if one fails), sends each installer to VirusTotal (`release/virustotal.sh`, with
the `release` environment's `VT_API_KEY`; the reports are linked at the end of
the notes) and attaches the installers, the updater artifacts and
`latest.json` to a draft release; publishing it makes the update visible to
installed copies, which look for the newest published `client-v*` release.

Before publishing the draft:

- The launch test passed in the release run (and in the pull request's
  `Client launch test (Linux)` check).
- Download the draft's Linux AppImage and open it once on a desktop; for
  Windows and macOS, ask a tester to open the draft's installer once (on
  Windows, a signed build on a PC with Smart App Control on). A
  build that opens on an error screen cannot reach its own update button,
  so its players have to download the next one by hand (0.1.1 did, on some
  Linux desktops).
- When publishing, leave **Set as the latest release** unticked: ticked (the
  default), GitHub makes the client the repository's latest release in place
  of the addon's (after 0.1.1 the addon's v0.2.6 had to be set back as
  latest).

The Linux builds hold no secrets. The signing secrets live only
in the GitHub environment `release`, used by three jobs: the macOS build (the
`APPLE_*` secrets) and the Windows build (the `ES_*` secrets), because their
signing happens during the build, and the release job, which runs no build
code: it signs the updater files
with `tauri signer sign`, writes `latest.json` and creates the draft. The
environment must be set up in the repository's settings (Settings >
Environments > `release`): a required reviewer, and deployment limited to
tags matching `client-v*`. Without that, anyone who can push a tag gets a
signed build.

The Windows app and installer are Authenticode-signed through SSL.com's
eSigner cloud signing once the `release` environment has its four secrets:
`ES_USERNAME` and `ES_PASSWORD` (the SSL.com account), `ES_CREDENTIAL_ID` (the
code-signing certificate's eSigner credential) and `ES_TOTP_SECRET` (the
secret behind the eSigner two-factor QR code, so CI signs without a phone).
Without them the msi is built unsigned, as before, and Windows 11's Smart App
Control refuses to run it (#3397); with only some of them the build fails.
With all four, the Windows job merges `src-tauri/tauri.windows-sign.conf.json`, whose
`bundle.windows.signCommand` runs `release/sign-windows.ps1` (SSL.com's
CodeSignTool, pinned by checksum in the workflow) on the app's `.exe` before
it goes into the installer and on the `.msi`, and checks both signatures
afterwards. The release notes must match: the job fails on notes that say
"now code-signed" for an unsigned build, or keep the "isn't code-signed"
first-launch line on a signed one.

The updater's private key is not in the repository; its public half is
`plugins.updater.pubkey` in `src-tauri/tauri.conf.json`. CI reads the private
key from the `release` environment's `TAURI_SIGNING_PRIVATE_KEY` and
`TAURI_SIGNING_PRIVATE_KEY_PASSWORD` secrets. A local release build needs the
same two variables:

```sh
TAURI_SIGNING_PRIVATE_KEY="$(cat path/to/updater.key)" \
TAURI_SIGNING_PRIVATE_KEY_PASSWORD=... \
pnpm tauri build --bundles appimage,deb
```
