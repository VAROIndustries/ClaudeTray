# ClaudeTray

**🌐 Tool page: [varo.industries/tools/claudetray](https://varo.industries/tools/claudetray)** — features, screenshots, install, and FAQ.


_Built by [VARØ Industries](https://varo.industries/apps#github)_

Windows system tray monitor for [Claude Code](https://docs.anthropic.com/en/docs/claude-code) usage. Like a battery meter for your Claude rate limits.

![System Tray](https://img.shields.io/badge/platform-Windows-blue)
![Python](https://img.shields.io/badge/python-3.12+-green)

## Features

- **Always-visible usage** — Tray icon shows 5-hour and 7-day rate limit percentages, color-coded green/yellow/red
- **Quick popup** — Click the tray icon for at-a-glance usage bars, session info, and recent projects
- **Web dashboard** — Full usage history charts, session browser, project launcher, and settings
- **Auto-detect** — Reads Claude Code's statusline data automatically, no configuration needed
- **Usage history** — Tracks usage over time in a local SQLite database
- **Run on startup** — Optional Windows startup integration
- **Claude Queue** — Optional: a count on the icon of the Claude sessions waiting on you (red for a permission prompt, amber for a question; finished sessions stay on the Claude Queue page only), a notification when one starts needing you, and a menu list with Open / Copy resume command / Snooze / Dismiss. Needs your own [Claude Queue](https://github.com/VAROIndustries/claude-queue) Worker
- **Claude Browsers** — Lists every browser profile with the Claude in Chrome extension, with its device ID. Click one to copy a "use this browser" line for Claude, so "Browser 1 / Browser 2" stops being a guess

## Install

### Download

Grab `ClaudeTray.exe` from the [latest release](../../releases/latest) and run it. No installer needed.

### Installer

`python build.py`, then `ISCC installer.iss` (Inno Setup 6) builds `dist\ClaudeTraySetup.exe`. It installs per-user to `%LOCALAPPDATA%\Programs\ClaudeTray` with a Start menu shortcut, no admin prompt.

### From source

```
git clone https://github.com/VAROIndustries/ClaudeTray.git
cd ClaudeTray
pip install -r requirements.txt
python -m claudetray
```

## Setup

ClaudeTray works automatically if you have Claude Code installed with the statusline hook enabled. It reads the statusline debug JSON that Claude Code emits.

### Statusline Hook

ClaudeTray reads from the statusline debug JSON file. The path is auto-detected: on Windows, it checks `%TEMP%\statusline_debug.json` first, then `%TMP%\statusline_debug.json`, and falls back to `/tmp/statusline_debug.json`. No path configuration is needed.

### Settings

Settings are stored in `~/.claudetray/settings.json`:

| Setting | Default | Description |
|---------|---------|-------------|
| `run_on_startup` | `false` | Launch ClaudeTray at Windows login |
| `refresh_interval_active` | `5` | Seconds between updates when session active |
| `refresh_interval_idle` | `60` | Seconds between updates when idle |
| `dashboard_port` | `5199` | Port for the web dashboard |
| `theme` | `dark` | Dashboard theme (dark/light) |
| `data_retention_days` | `30` | How long to keep usage history |
| `queue_url` | `null` | Claude Queue Worker URL (else read from `~/.claude-queue.json`) |
| `queue_view_key` | `null` | Claude Queue view key (else `viewKey` in `~/.claude-queue.json`) |
| `queue_refresh_interval` | `20` | Seconds between Claude Queue checks |

### Claude Queue

Off until it has a Worker URL and **view key**. It reads them from `queue_url` and `queue_view_key` in
`~/.claudetray/settings.json`, or else from `url` and `viewKey` in `~/.claude-queue.json` (the file the
Claude Queue plugin already uses). It checks every `queue_refresh_interval` seconds (default 20).

### Claude Browsers

Claude names connected browsers "Browser 1", "Browser 2" in connection order, which changes between
sessions. The extension keeps a stable device ID in each profile's extension storage (a LevelDB
database); ClaudeTray reads only its `bridge…` keys, read-only, from Chrome, Chrome Beta, Edge, Brave and
Island. Profiles that share an ID are flagged, because Claude can't tell them apart. The list refreshes
every 5 minutes, or use **Refresh**. These keys are internal to the extension, so an extension update
could break this.

## Build

```
pip install pyinstaller
python build.py
```

Output: `dist/ClaudeTray.exe`

## License

MIT
