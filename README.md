# Supra Hub - Discord Redirect

A small standalone Roblox script that shows the Supra Hub Discord invite and tells users that the keyless scripts are in the Discord. It copies the invite to the clipboard as soon as the card appears.

Invite: **https://discord.gg/2dNHkffzEV**

## Loadstring

```lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/SupraStar1/supraDiscord/refs/heads/main/redirect.lua"))()
```

## What it does

- Shows a Carbon/Aurora card with the headline **Keyless scripts are in our Discord**, a short line pointing to the Supra Discord, and the invite URL in a selectable read-only box.
- Copies `https://discord.gg/2dNHkffzEV` to the clipboard when the card opens, using `setclipboard` (or legacy `toclipboard` when available).
- **COPY INVITE** copies again and briefly changes to **COPIED**. If no clipboard function exists, the status line tells the user to select the invite and press Ctrl+C.
- **CLOSE** removes the card. Re-executing the script replaces the previous card instead of stacking duplicates.
- Mounts into `gethui()` when available, then tries `CoreGui`, then falls back to `PlayerGui`. Scales to fit small screens and stays across respawns.
- No external libraries, no HTTP requests, no images.

## Files

| File | Purpose |
|---|---|
| `redirect.lua` | The complete script. |

## Checks

- Compiled and run against a mock Roblox UI environment with `luau.exe -O1` (Luau 0.750): all three parent paths (`gethui`, `CoreGui`, `PlayerGui` after a permission failure), auto-copy, copy button feedback, clipboard-unavailable fallback and close button passed.
- Not run inside a live Roblox client; clipboard and `gethui` availability depend on the executor.
