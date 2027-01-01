# Blood Browser Desktop

A desktop browser written in [Blood](https://blood-lang.org), built on the
Blood engine from [context-dot-dev/blood-browser](https://github.com/context-dot-dev/blood-browser)
(MIT — see [NOTICE.md](NOTICE.md)). The engine runs JavaScript, lays out and
paints pages, and renders screenshots/PDFs with no Chromium inside; the new
desktop shell (`pkg/desktop`, all Blood) puts a Zen/Vivaldi-style browser
around it: sidebar tabs, workspaces, split view, glance, stacks, web
panels, and built-in Notes/Mail/Calendar/Feeds/Bookmarks/History/Dashboard.

```sh
# engine (one-off, pinned Blood 0.0.21 toolchain auto-selected by workspace.blood)
blood build app.main -o blood-browser
# desktop shell
blood pkg fetch
blood build desktop.main -o blood-browser-desktop
./blood-browser-desktop --check-engine
./blood-browser-desktop --headless-load https://example.com
./blood-browser-desktop            # GUI (needs a display)
./blood-browser-desktop --profile Work
```

The desktop binary finds the engine as `$BLOOD_BROWSER_ENGINE`, a sibling
`blood-browser` next to itself, or on `PATH`. State is one JSON file per
profile under `$BLOOD_BROWSER_DESKTOP_HOME`, else
`$XDG_CONFIG_HOME/blood-browser-desktop`, else `~/.config/blood-browser-desktop`.

Tests (headless):

```sh
blood test desktop        # shell feature/state tests
./blood-browser text --html '<h1>Field notes</h1>'
./blood-browser markdown https://example.com
./blood-browser screenshot https://example.com -o page.png
./blood-browser pdf https://example.com -o page.pdf
./blood-browser-desktop --check-engine
./blood-browser-desktop --headless-load https://example.com
```

## Feature matrix

Engine features (unchanged `pkg/app` CLI): `html`, `markdown`, `text`,
`links`, `extract`, `eval`, `screenshot`, `pdf`, `serve` (HTTP + CDP for
Playwright/Puppeteer + WebDriver for Selenium), `mcp`, `agent`. See
`docs/` and `apps/` history in this repo's upstream docs under `docs/`.

| Source | Feature | Desktop status |
|---|---|---|
| Zen | Workspaces (+ container per workspace) | ✅ sidebar workspaces, switch/rename data, per-tab container |
| Zen | Compact Mode | ✅ hides toolbar/sidebar |
| Zen | Glance | ✅ overlay preview, expand-to-tab, send-to-split |
| Zen | Split View (≤4, H/V/Grid) | ✅ panes with layout toggle |
| Zen | Vertical tab sidebar | ✅ default layout, left or right |
| Zen | Zen Mods store | ◐ toolbar/theme settings kept locally; no online mod store |
| Zen | Window sync | ◐ single-window shell in v1; profiles are synced JSON files |
| Vivaldi | Tab Stacks | ✅ group/collapse/ungroup |
| Vivaldi | Tab Tiling | ✅ = Split View |
| Vivaldi | Tab Hibernation | ✅ sleep/wake, hibernate others |
| Vivaldi | Sessions / Profiles | ✅ save+restore session; `--profile NAME` state files |
| Vivaldi | Web Panels | ✅ panel list; opens through the engine (no embedded webview in v1) |
| Vivaldi | Mail / Calendar / Feed Reader / Notes / Dashboard | ✅ local-data built-ins (mail has no SMTP transport in v1) |
| Vivaldi | Quick Commands / Command Chains | ✅ ranked quick search; chains run via model (tested) |
| Vivaldi | Mouse Gestures / Spatial Nav | ◐ gesture map + spatial math implemented and tested |
| Vivaldi | Capture / PDF | ✅ toolbar buttons drive engine screenshot/PDF |
| Vivaldi | Speed Dials | ✅ Bookmarks view doubles as speed dials |
| Vivaldi | Customizable UI | ✅ toolbar tool visibility/order in settings (model + persisted) |
| Vivaldi | Ad/tracker blocker / VPN / E2E Sync | ◐ engine request blocking is available in the engine; VPN/E2E-sync are not in this shell |

Honest limits of the desktop shell (v1): page content is shown as the
engine's rendered Markdown/text rather than painted pixels inside the
window, loads are synchronous per tab, and there is one window. The engine
binary itself is a full browser (JS, layout, paint, screenshot, PDF, CDP,
WebDriver, MCP) — drive it directly for those.

## Layout

- `pkg/app`, `pkg/engine`, `pkg/dom`, `pkg/css`, … — the Blood engine (MIT, upstream).
- `pkg/desktop` — this repo's new code, 100% Blood:
  `model.blood`, `features.blood`, `store.blood`, `engine.blood`, `app.blood`.

Pre-alpha: Blood has no back-compat promise before 1.0, and upstream calls
`std.crypto`/`std.hash` unaudited. Do not use for production yet.
