# Claude Usage Monitor

A native macOS menu-bar app that tracks your [Claude.ai](https://claude.ai) usage in real time — no API key needed.

<img src="ClaudeUsageMonitor/Assets/AppIcon_128.png" width="128" alt="App Icon" />

> ### 🍴 This is a fork
> This project is a fork of **[theDanButuc/Claude-Usage-Monitor](https://github.com/theDanButuc/Claude-Usage-Monitor)**, the original macOS menu-bar app by [**Dan Butuc**](https://github.com/theDanButuc). All the credit for the original app goes to him — thank you! 🙏
>
> This fork is maintained by [**Charles Durst**](https://github.com/chuck-durst) and adds, among other things, the direct-API rewrite, the Sonnet / Claude Design / Extra usage / Daily routine bars, in-app auto-update, and a simplified popover. See the [changelog](#changelog) for details.

---

## Changelog

### v2.4.1
- **Log Out** — a "Log Out…" item in the right-click menu signs you out: it deletes the Keychain session token and clears the Claude WebView cookies, then reopens the sign-in window. Useful when the data stops loading because the session has expired and there was previously no way to reconnect

### v2.4.0
- **Consumption pace** — each session / weekly bar now shows whether you're *under pace*, *on track*, or *over pace* for the reset (e.g. "On track · ~70% by reset"), based on how much you've used vs. how far through the window you are
- **Pace-coloured menu-bar icon** — the icon tints green (under) / orange (normal) / red (over) from the worst pace across the session and weekly windows (grey when data is stale)
- **Compact menu bar** — a "Compact (icon only)" toggle in the right-click menu hides the numbers and keeps just the icon, to save space in the menu bar

### v2.3.0
- **Start at Login** — toggle in the right-click menu to launch the app automatically when you log in to macOS, backed by `SMAppService` (macOS 13+)
- **Secure token storage** — the Claude `sessionKey` is now stored encrypted in the macOS Keychain instead of a plaintext `UserDefaults` plist
- **Simplified popover tips** — removed the graduated tip cards (and their copy-to-clipboard buttons); the popover now shows a single "Almost out" alert when the current session is ≥ 95 % used
- **Fixed first-launch login flow** — clicking the menu-bar icon no longer reopens the login window or flashes the popover; the popover now shows a clear "Sign in to Claude" state when signed out, and the first refresh after logging in can no longer get stuck (no more "restart the app to make it work")
- **`Build & Install.command`** — a double-clickable file at the repo root that rebuilds the app and reveals the fresh DMG in Finder

### v2.2.1
- **Hourly update check** — app now checks for new versions every hour in the background, not just at launch
- **In-app download** — when an update is available, click "Update Now" to download the DMG directly in the app; a progress bar is shown during download; click "Open & Install" when ready — Finder opens the DMG for a 1-step drag-install

### v2.2.0
- **Claude Design usage bar** — new weekly progress bar for Claude Design usage, shown automatically when your plan has Claude Design allocation; tracks the `seven_day_omelette` bucket from the API

### v2.1.0
- **Daily routine runs** — new progress bar tracking Claude Code Routine run budget per day (Pro: 5/day, Max: 15/day, Team/Enterprise: 25/day); shown automatically when your plan includes Routines
- **Routine run notifications** — alerts when 1 run remains and when all runs are exhausted for the day
- Data fetched from a dedicated API endpoint (`/v1/code/routines/run-budget`), plan limits are read directly from the API — no hardcoding

### v2.0.0
- **Direct API** — migrated from DOM scraping + JS injection (WKWebView) to direct URLSession calls against Claude's internal REST API; faster, more reliable, no page-load delays
- **Sonnet usage bar** — dedicated weekly progress bar for Sonnet model usage (Max plan only), contributed by [DukeOfCheese](https://github.com/DukeOfCheese)
- **Extra usage bar** — monthly credit spend progress when Extra Usage is enabled on your account, contributed by [DukeOfCheese](https://github.com/DukeOfCheese)
- **Cleaner auth flow** — session key extracted once from login WKWebView; all subsequent requests are plain URLSession with no browser overhead

---

## Demo

<img src="screenshots/recording.gif" alt="Claude Usage Monitor demo" />

<img src="screenshots/Screenshot.png" width="260" alt="Claude Usage Monitor popover" />

---

## Features

- **Menu-bar only** — no Dock icon, stays out of your way
- **Colour-coded icon** — green → orange → red as usage climbs
- **Multi-bar dashboard** — separate horizontal bars for Current session, Weekly limits (all models), Sonnet-specific usage (Max plan), and Claude Design usage
- **Daily routine runs** — tracks Claude Code Routine run budget per day (Pro: 5, Max: 15, Team/Enterprise: 25), shown automatically when your plan includes Routines
- **Extra usage tracking** — displays monthly credit spend progress when Extra Usage is enabled on your account
- **Direct API** — reads data straight from Claude's internal API; no DOM scraping, no JS injection
- **Reset countdowns** — "Resets in X hr Y min" for the session window; "Resets [Day] [Time]" for weekly limits
- **Configurable auto-refresh** — 30s / 1m / 2m / 5m / 10m, set via right-click menu
- **Native notifications** — contextual alerts at 75%, 80%, 90%, 95%, 100% usage, on session reset, and when routine runs are running low or exhausted
- **Almost-out alert** — in-popover warning when the current session is nearly exhausted (≥ 95 %)
- **Stale data indicator** — icon turns grey and shows ⚠ if data is older than 10 minutes
- **Right-click context menu** — quick usage info and settings without opening the popover
- **In-app update banner** — notified when a new version is available on GitHub; checks every hour automatically
- **One-click update download** — "Update Now" downloads the DMG in-app with a progress bar; "Open & Install" opens it in Finder for drag-install (1 step)
- **Persisted login** — you only log in once; session is reused automatically
- **Secure token storage** — the session token is kept encrypted in the macOS Keychain, never in a plaintext preferences file
- **Start at Login** — optional auto-launch when you sign in to macOS (toggle in the right-click menu)

---

## Installation (recommended — pre-built DMG)

> **Requires macOS 13 Ventura or later.**

### Step 1 — Download

Download the latest **ClaudeUsageMonitor.dmg** from the [Releases page](https://github.com/chuck-durst/Claude-Usage-Monitor/releases/latest).

### Step 2 — Install

1. Double-click `ClaudeUsageMonitor.dmg` to mount it
2. Drag **ClaudeUsageMonitor** into the **Applications** folder shortcut

### Step 3 — First launch (Gatekeeper bypass)

Because the app is **ad-hoc signed** (not yet notarized with an Apple Developer ID), macOS will block it on first open.

**Do this once:**

```
Right-click ClaudeUsageMonitor.app → Open → Open
```

Or via Terminal:

```bash
xattr -cr /Applications/ClaudeUsageMonitor.app
open /Applications/ClaudeUsageMonitor.app
```

> You will **not** need to do this again after the first successful launch.

### Step 4 — Log in to Claude

A browser window opens automatically on first run. Log in to your Claude.ai account normally. The window closes by itself when login succeeds and the app icon appears in your menu bar.

---

## Usage

| Element | Meaning |
|---------|---------|
| **Green** `12% \| 24%` | Plenty of messages left (< 50 % used) |
| **Orange** `62% \| 71%` | Getting close — keep an eye on it |
| **Red** `91% \| 88%` | Almost out — act fast |
| **Grey** `⚠ 24% \| 30%` | Data is stale (last update > 10 min ago) |

The left value is the **Current session %**, the right value is the **Weekly limits %**.

**Left-click** the icon to open the popover:

- **Plan usage limits** section with progress bars:
  - **Current session** — rate-limit window usage with "Resets in X hr Y min" countdown
  - **Weekly limits / All models** — billing-period usage with reset day and time (e.g. "Resets Fri 10:00 AM")
  - **Sonnet** — Sonnet-specific weekly usage (Max plan only)
  - **Claude Design** — weekly Claude Design usage bar, shown automatically when your plan includes a Claude Design allocation
  - **Extra usage** — monthly credit spend bar (X of Y credits), shown only when Extra Usage is enabled on your account
  - **Daily routine runs** — run budget bar for Claude Code Routines (shown when your plan includes Routines)
- **Refresh button** (↻) — force an immediate refresh
- **Quit button** — exit the app

**Right-click** the icon for a quick context menu:

- Current usage and reset countdown at a glance
- **Refresh Interval** submenu — choose 30s / 1m / 2m / 5m / 10m (persisted across launches)
- **Refresh Now** — immediate refresh
- **Start at Login** — toggle auto-launch at macOS sign-in
- **Quit**

---

## Building from source

You need **Xcode Command Line Tools** (free) — full Xcode is not required.

```bash
xcode-select --install   # if not already installed
```

Clone and build:

```bash
git clone https://github.com/chuck-durst/Claude-Usage-Monitor.git
cd Claude-Usage-Monitor

bash scripts/build.sh             # native arch (arm64 or x86_64)
bash scripts/build.sh --universal # universal binary (arm64 + x86_64)
```

Produces `dist/ClaudeUsageMonitor-vX.X.X.dmg` ready to install.

> **Shortcut:** double-click **`Build & Install.command`** at the repo root to build and open the `dist/` folder in Finder in one step.

### Regenerate the app icon

```bash
swift scripts/make_icon.swift
# Produces /tmp/AppIcon.icns — copy to ClaudeUsageMonitor/Assets/AppIcon.icns
```

---

## How it works

### Data source

The app calls Claude's internal REST API directly:

- `GET /api/organizations` — resolves your organisation ID (cached after first call)
- `GET /api/organizations/{org_id}/usage` — returns utilization percentages and reset timestamps for all windows (`five_hour`, `seven_day`, `seven_day_sonnet`, `seven_day_omelette`, `extra_usage`)
- `GET /v1/code/routines/run-budget` — returns daily routine run budget (`used` / `limit`); called automatically after each usage refresh

Auth is via the `sessionKey` cookie, extracted from the login WKWebView after OAuth and stored in the **macOS Keychain** (encrypted at rest) — never in a plaintext `UserDefaults` plist. All subsequent requests are plain `URLSession` calls — no WKWebView or JS injection at runtime.

### Session persistence

On first launch a browser window opens so you can log in to Claude.ai. The `sessionKey` cookie is extracted and stored in the macOS Keychain. If the session expires, the login window reappears automatically.

---

## Troubleshooting

| Symptom | Fix |
|---------|-----|
| "Cannot be opened because the developer cannot be verified" | Right-click → Open, or run `xattr -cr /Applications/ClaudeUsageMonitor.app` |
| Login window keeps appearing | Your Claude session expired — log in again |
| All bars show 0% | Session key may be invalid — quit, delete the app from Applications, reinstall and log in again |
| Sonnet bar not visible | Only shown on Max plan accounts |
| Extra usage bar not visible | Only shown when Extra Usage is enabled on your Claude account |
| Routine runs bar not visible | Only shown when your plan includes Claude Code Routines (Pro, Max, Team, Enterprise) |
| Claude Design bar not visible | Only shown when your plan includes a Claude Design allocation and usage is above 0% |
| Icon missing from menu bar | Quit via the popover's Quit button and re-open the app |
| App won't launch after macOS update | Rebuild from source with the updated SDK |

---

## Project structure

```
Claude-Usage-Monitor/
├── ClaudeUsageMonitor/
│   ├── ClaudeUsageMonitorApp.swift   # @main entry point
│   ├── AppDelegate.swift             # Status bar, popover, refresh timer, login window
│   ├── LoginWindowController.swift   # Login WebView + sessionKey extraction
│   ├── Models/
│   │   └── UsageData.swift           # Data model + computed helpers
│   ├── Services/
│   │   ├── ClaudeAPIService.swift    # URLSession-based API client
│   │   ├── KeychainStore.swift       # Keychain wrapper for the session token
│   │   ├── NotificationService.swift # Usage threshold & reset notifications
│   │   └── UpdateService.swift       # GitHub Releases update check
│   ├── Views/
│   │   ├── ContentView.swift         # Popover UI (multi-bar dashboard)
│   │   ├── TipRowView.swift          # Single usage-alert row
│   │   └── CircularProgressView.swift
│   ├── Assets/                       # App + menu-bar icons
│   ├── Info.plist
│   └── ClaudeUsageMonitor.entitlements
├── scripts/
│   ├── build.sh                      # Local build + DMG script
│   └── make_icon.swift               # Icon generator (Swift script)
├── screenshots/
├── .github/workflows/
│   └── release.yml                   # CI: build & publish DMG on git tag
├── Build & Install.command           # Double-click to build + open dist/
└── .gitignore
```

---

## Requirements

- macOS 13 Ventura or later
- An active Claude.ai account (Free, Pro, Team, or Max)
- Internet connection

---

## License

MIT License — see [LICENSE](LICENSE). Original work © Dan Butuc; fork modifications © Charles Durst. Feel free to use and contribute.

---

## Acknowledgements

| | |
|---|---|
| [![theDanButuc](https://github.com/theDanButuc.png?size=50)](https://github.com/theDanButuc) | **[Dan Butuc](https://github.com/theDanButuc)** — original author of [Claude-Usage-Monitor](https://github.com/theDanButuc/Claude-Usage-Monitor). This project is a fork of his work. Thank you! 🙏 |
| [![DukeOfCheese](https://github.com/DukeOfCheese.png?size=50)](https://github.com/DukeOfCheese) | **[DukeOfCheese](https://github.com/DukeOfCheese)** — proposed the migration from DOM scraping to direct API calls, the Sonnet usage bar, and the extra usage bar ([PR #3](https://github.com/theDanButuc/Claude-Usage-Monitor/pull/3)). These ideas shaped v2.0.0. |
