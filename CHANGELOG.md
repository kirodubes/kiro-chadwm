# Changelog

## 2027.01.02

### What Changed

- **Shortcuts reach your window while a notification is on the screen.** Before, Super+Q closed the notification instead of your window,
  Super+F did nothing, and the bar showed "xfce4-notifyd" as the title.
- **Notifications stay clear of the bar.** They could cover the tray icons.

### Technical Details

- Same repair as in ohmychadwm (`e6ea6f0`): a window of the type `_NET_WM_WINDOW_TYPE_NOTIFICATION` is mapped and raised but not managed, and
  `configurerequest()` shifts it by the height of the bar.
- Tested in QEMU, old and new version next to each other: Super+Q, Super+F, typing, click to close, three popups, a restart with a popup open.
- Who rebuilds from an older copy in `~/.config/chadwm` builds that older `dwm.c`.

### Files Modified

- `etc/skel/.config/chadwm/chadwm/dwm.c`, `CHANGELOG.md`

## 2026.12.30

### The update count in the bar is right

- **What Changed:** the bar kept saying "1 updates" for more than three hours after you had updated, and it could never say "Fully Updated". It now counts again right after pacman is done, and every hour.
- **Technical Details:** `bar.sh` looks at the time of `/var/lib/pacman/local` and waits while pacman runs (`db.lck`). Exit code 1 of `checkupdates` (no internet) shows nothing and is tried again every minute.
  Tested in a KiroTux Chadwm VM: updates waiting, pacman busy, done, no internet, internet back. New users get it; an existing `~/.config/chadwm` is not touched.
- **Files Modified:** `etc/skel/.config/chadwm/scripts/bar.sh`

## 2026.12.28

### What Changed

- **Ctrl + Alt + comma opens Mintstick:** the key was dead, sxhkd wants the word `comma`. New users; goes out with the next build.

### Technical Details

- Same repair as in ohmychadwm (`8be5080`).

### Files Modified

- `etc/skel/.config/chadwm/sxhkd/sxhkdrc`

## 2026.12.26

### Super + Ctrl + Shift + V: Virtual Machine Tweak Tool

- **What Changed:** Super + Ctrl + Shift + V opens the Virtual Machine Tweak Tool (Erik), next to G for the Gaming Tweak Tool, the same key on every Kiro
  desktop. With Virtual Machine Tweak Tool Premium installed it opens Premium.
- **Technical Details:** the key was free here. New users get it; existing users keep their own configuration.
- **Files Modified:** `keybindings-azerty.txt`, `keybindings-qwerty.txt`, `keybindings.txt`, `sxhkdrc`, `CHANGELOG.md`

## 2026.12.23

### What Changed
- **The volume icon in the tray is now pasystray; volctl and snixembed are gone.** volctl 1.x could only show its icon
  through snixembed, and snixembed crashed after some hours, which took the icon away until the next login.
  Scroll on the icon changes the volume, a right click opens the menu. An existing home folder keeps its old start
  lines: refresh the config with `skell` to get the new icon.
- **Super+Shift+R keeps the tray icons.** Restarting chadwm used to close the network and volume icons.
- **The volume icon is readable on a light bar.** It was always white, so it nearly disappeared with a light theme. It is
  dark on a light bar now and still white on a dark one.
  If chadwm was built from your own config folder (any look or setting in the TWM tool does that), run `skell` and apply
  the look again to get this.

### Technical Details
- The start block waits up to 10 s until PipeWire's default sink is in the sink list. pasystray never repaints its
  icon when it only learns the default sink later, so starting too early left its blue "not connected" logo.
- `run pasystray -S` keeps its own line, so the Startup apps page of the TWM tool Premium can switch it on and off.
- kiro-system-files hides the XDG autostart entry pasystray ships (second icon in XFCE, early start in leftwm).
- The package now depends on `pasystray` and `libpulse` (`pactl`).
- The tray announces white as its icon colour (`_NET_SYSTEM_TRAY_COLORS`), as ohmychadwm does: GTK draws symbolic
  icons black without it.
- `cleanup()` hands the icon windows back to the root window before it destroys the tray (ported from ohmychadwm).
- `_NET_SYSTEM_TRAY_COLORS` is dark (`#222222`) when the tray background's luminance is above 55 %, else white. It follows `SchemeNorm`, the background of the tray.
  A pasystray that keeps running while the theme changes repaints at the next volume change.

### Files Modified
- `etc/skel/.config/chadwm/scripts/run.sh`
- `etc/skel/.config/chadwm/chadwm/dwm.c`

## 2026.12.20

### What Changed
- **Super+Ctrl+Shift+G opens the Gaming Tweak Tool.** The key runs `gaming-tweak-tool`; when the paid Premium is installed the same command opens Premium. It sits next to Super+Ctrl+S (kiro-keybindings) and is listed in the keybindings cheatsheet.

### Technical Details
- Same form as the `kiro-keybindings` block: an sxhkd entry `super + ctrl + shift + g` right after `super + ctrl + s`. Cheatsheet line: `super + ctrl + shift + g  gaming-tweak-tool (Steam, GameMode, game tweaks)`.

### Files Modified
- `etc/skel/.config/chadwm/keybindings-azerty.txt`, `etc/skel/.config/chadwm/keybindings-qwerty.txt`, `etc/skel/.config/chadwm/keybindings.txt`, `etc/skel/.config/chadwm/sxhkd/sxhkdrc`

## 2026.12.18

### What Changed
- **A new chadwm build runs right after Super+Shift+R.** run.sh's relaunch loop now runs `hash -r` first: the
  shell kept the path it found at login (`/usr/bin/chadwm`), so the build the tweak tools put in `/usr/local/bin` for a
  look ran only after the next login (KiroTux chadwm respin on Q, 2026-12-18).
- **Your chosen wallpaper stays after login.** run.sh started Variety as `variety -n`, which shows the next picture,
  so every login (and every chadwm restart from the tweak tools) replaced the wallpaper with a new one, often a random
  download. It now starts plain `variety`; the picture in `~/.fehbg` stays (KiroTux chadwm test round, all four
  systems).
- **Package updates of chadwm reach the session again.** The install script built a second chadwm into
  `/usr/local/bin`, which comes first on PATH and is owned by no package, so later updates of `/usr/bin/chadwm` were
  never used. The recipe's `readme.install` (in KIRO-PKG-BUILD-APPS) no longer does that; `/usr/local/bin/chadwm` is
  again only the user's own build from the tweak tools. An existing copy stays until the user removes it or applies
  a setting.

### Files Modified
- `etc/skel/.config/chadwm/scripts/run.sh` (+ recipe `readme.install`)

## 2026.12.13

### What Changed
- **The bar script (`bar.sh`) no longer keeps running after logout.** Its loop never noticed that the X session had ended, the
  same bug kiro-dusk's status loop had (still running an hour after logout on the kiro-awesome VM). It now stops on its
  first update after X is gone.
  The same change is in the twin kiro-chadwm-nemesis.

### Technical Details
- `xsetroot -name ... || exit 0`: xsetroot fails ("unable to open display") once X is gone, so that failure ends
  the loop. Simpler than an `xprop -root -spy` wrapper and covers every way a session ends. Tested with a
  throwaway Xvfb: running while X is up, gone one tick after X is killed. Reaches new users and `skell` runs (skel
  file); an existing user's copy in `~/.config` keeps the old loop.

### Files Modified
- `etc/skel/.config/chadwm/scripts/bar.sh`

## 2026.12.11

### What Changed
- Media keys (play/next/previous) need `playerctl`; the package recipe now depends on it (brightnessctl was already there).

### Technical Details
- Recipe (KIRO-PKG-BUILD-APPS) only: `'playerctl'` added to depends. Found while checking every X11 TWM after the kiro-awesome media-key fix.

### Files Modified
- none in this repo (recipe `KIRO-PKG-BUILD-APPS/kiro-chadwm/PKGBUILD`)

## 2026.12.10

### What Changed
- **The installer starts by itself on the live ISO.** A chadwm-only ISO built with KIB has no XFCE to launch
  Calamares, so the live session had nothing to install with. `run.sh` now starts it, the same way ohmychadwm does.
- **Ctrl+Alt+H opens the new Kiro TWM Tweak Tool**: resolution, wallpaper, colour theme, bar colours, gap and
  border (it rebuilds chadwm for you). Listed in all three keybindings files. The package now depends on
  `kiro-twm-tweak-tool`.
- **The bar shows its status again** (clock, CPU, memory) when chadwm was installed with ATT: the package now
  depends on `dash`, which `bar.sh` and the bar themes run with.
  The same change is in the twin kiro-chadwm-nemesis.

### Technical Details
- `run.sh`: `sh -c '[ -d /run/archiso/bootmnt ] && calamares_polkit -d -style kvantum' &`. The bootmnt folder exists
  only in the live session, so on an installed system the line does nothing; nothing has to remove it after the
  install. It runs after the polkit agent, because `calamares_polkit` asks for the password through pkexec.
- Existing users keep their own `run.sh` (skel is copied once): only new users and fresh installs get the line.
- `dash` dependency: `bar.sh` and `bar_themes/*` start with `#!/bin/dash`; without dash the bar script never runs
  and the bar shows only `chadwm-6.5` (seen on a VM where chadwm came from ATT). Added in the recipe
  (`~/KIRO-PKG-BUILD-APPS/kiro-chadwm*/PKGBUILD`).

### Files Modified
- `etc/skel/.config/chadwm/scripts/run.sh`
- `etc/skel/.config/chadwm/sxhkd/sxhkdrc`
- `etc/skel/.config/chadwm/keybindings.txt`, `keybindings-qwerty.txt`, `keybindings-azerty.txt`

## 2026.12.08

### What Changed
- **Config folder created at login** when it is missing (a desktop installed after the user was made never got it from skel), through kiro-seed-config from kiro-system-files.
- Workspace keys work on QWERTY too (super+1..9 next to the AZERTY keys).
- Brightness keys use brightnessctl, limited to the backlight.
- Session shown as "Kiro Chadwm"; the selected app-menu entry has a colour again.

### Technical Details
- Promoted from the testing twin kiro-chadwm-nemesis (e4971c1): its tested files copied in, not merged, so the twin's docs and package name stay there.
- Tested on the twin on picard and riker (logins as new and existing users, break test, ATT install test 2026-12-08).

### Files Modified
- `etc/skel/.config/chadwm/chadwm/config.def.h`
- `etc/skel/.config/chadwm/keybindings.txt`
- `etc/skel/.config/chadwm/rofi/colors.rasi`
- `usr/bin/exec-chadwm`
- `usr/share/xsessions/chadwm.desktop`

## 2026.12.06

### What Changed
- **The brightness keys work again.** chadwm ran `/usr/bin/light`, which no package installed: its GitHub repo is
  gone and it only exists as an AUR package (chaotic-aur), so the keys did nothing. They now run `brightnessctl`
  (official `extra` repo, maintained upstream), which is a new dependency. The sxhkd brightness bindings moved from
  `xbacklight` to `brightnessctl` too.
- **Middle-clicking the status text opens a terminal again, and so does rofi's run-in-terminal.** Both called `st`,
  which no package installs or builds, so nothing happened. They now open `alacritty`, the terminal kiro-chadwm
  already depends on and the one Super+Return opens.

### Technical Details
- `light_up`/`light_down` in config.def.h, config.def-qwerty.h and config.def-azerty.h: `brightnessctl -c backlight set 5%+` / `5%-`. sxhkdrc: the same with `10%`.
- `-c backlight` is needed: without it brightnessctl falls back to any LED when there is no backlight. On riker
  (desktop) it picked `input18::numlock`; with the class set it stops with "Failed to read any devices".
- brightnessctl changes the backlight through systemd-logind, so no setuid or udev rule is needed.
- Existing users keep their own `~/.config` copy with `light` until they update it from skel.
- `ClkStatusText` + `Button2` in config.def.h, config.def-qwerty.h and config.def-azerty.h: `SHCMD("alacritty")`. rofi `config.rasi`: `terminal: "alacritty";`. The bundled st source in `~/.config/chadwm/st/` stays for users who build it themselves.

### Files Modified
- `etc/skel/.config/chadwm/chadwm/config.def.h`
- `etc/skel/.config/chadwm/chadwm/config.def-qwerty.h`
- `etc/skel/.config/chadwm/chadwm/config.def-azerty.h`
- `etc/skel/.config/chadwm/sxhkd/sxhkdrc`
- `etc/skel/.config/chadwm/rofi/config.rasi`

## 2026.11.20

### What Changed
- **The volume icon is back in the tray.** volctl 1.x (the GTK4 rewrite) only offers a StatusNotifierItem icon,
  which the XEmbed systray of chadwm cannot show, so volctl ran without any visible icon. The session now starts
  `snixembed`, which turns StatusNotifierItem icons into XEmbed tray icons.

### Technical Details
- `run.sh`: `snixembed --fork` runs before `volctl`, only when it is installed and not already
  running. `--fork` returns once it owns the watcher name, so volctl finds it when it starts.
- The package PKGBUILD lists `snixembed` as an optional dependency; ATT and the ISO install it with this session.
- Existing users keep their old `~/.config` copy until kiro-skell or a manual copy updates it.

### Files Modified
- `etc/skel/.config/chadwm/scripts/run.sh`
- `CHANGELOG.md`

## 2026.11.03

### What Changed
- The compositor toggle's notifications ("Starting compositor…" / "Stopping compositor…") speak 13 languages:
  Dutch, German, Spanish, French, Portuguese (Brazil), Russian, Hungarian, Italian, Turkish, Polish, Japanese, Chinese (simplified) and Romanian. They follow the system language; English stays the fallback.

### Technical Details
- gettext domain `kiro-chadwm`, `.mo` files in skel `chadwm/scripts/locale/` next to the script, so they reach
  users with the skel; the PKGBUILD needs no change. Same `_t` pattern and wording as ohmychadwm's toggle, whose
  translations were reused. `po/make-mo.sh` extracts, merges and compiles. "..." became "…".

### Files Modified
- etc/skel/.config/chadwm/scripts/fastcompmgr-toggle.sh, etc/skel/.config/chadwm/scripts/locale/ (new)
- po/ (new), README.md, CLAUDE.md

## 2026.10.25

### Variety + pywal keys recolour from the new wallpaper

**What Changed.** Alt+Shift+T/N/P/F wait 3 seconds before running `wal`. `variety` returns before it writes the new wallpaper, so `wal` often took its colours from the previous one.

**Technical Details.** Same fix as kiro-wayfire and ohmychadwm: `variety -X && sleep 3 && wal -i ...`. Alt+Shift+U runs only `wal` and needs no wait.

**Files Modified.** `etc/skel/.config/chadwm/sxhkd/sxhkdrc`

## 2026.10.22

### Power menu key calls kiro-powermenu

**What Changed.** Super+Shift+X now runs `kiro-powermenu` instead of the old name `edu-powermenu`, and the keybindings cheatsheet says so. The package now depends on `kiro-powermenu`, so the menu is always installed with this desktop.

**Technical Details.** Plain rename of the command. `kiro-powermenu` still ships `edu-powermenu` as a second command, so configs users already have in `~/.config` keep working.

**Files Modified.** `etc/skel/.config/chadwm/keybindings.txt`, `etc/skel/.config/chadwm/keybindings-qwerty.txt`, `etc/skel/.config/chadwm/sxhkd/sxhkdrc`, `etc/skel/.config/chadwm/keybindings-azerty.txt`

## 2026.10.19

### What Changed
- Added the new ohmychadwm keybindings (added to ohmychadwm today) so they work the same here:
  - Super+Ctrl+L locks the screen
  - Super+Ctrl+A opens pavucontrol
  - Super+Ctrl+Shift+A opens an AI agent (`alacritty -e claude`); Claude Code is not part of Kiro, so without it the terminal closes straight away
  - Super+Shift+F opens thunar
  - Super+Shift+B opens vivaldi
  - Super+Shift+N opens code
  - Super+Shift+M opens spotify
  - XF86AudioMicMute mutes the microphone
  - Alt+volume keys change the volume by 1%
- Left out because the key already does something else here: Super+K (focus previous window).

### Technical Details
- Propagated with `kiro-update-keybindings.py`, then checked by hand: the engine does not expand sxhkd `{h,j,k,l}` braces, i3 `$down`-style variables, or the WM-native configs, so it proposed some keys that were already taken.
- Super+W (close) and Super+Up/Down (focus) were not ported; they are window-manager actions, native per WM.
- `ctrl+alt+x` → `oma` was not ported: oma is ohmychadwm Appearance and only works there.
- Added the new keys to the cheatsheets and bumped its Generated date.

### Files Modified
- `etc/skel/.config/chadwm/sxhkd/sxhkdrc`
- `etc/skel/.config/chadwm/keybindings.txt`
- `etc/skel/.config/chadwm/keybindings-qwerty.txt`
- `etc/skel/.config/chadwm/keybindings-azerty.txt`

## 2026.09.27

### What Changed
- Reworded the `keybindings.txt` header: dropped "DO NOT EDIT BY HAND" and the generator name, added a line telling users it lists the default bindings and they can edit it to match their own. A user changed a binding, expected the file to update itself, and went looking for a generator that isn't part of Kiro.

### Technical Details
- `Generated:` now carries only the date, so the kiro-keybindings HTML/PDF footer (which prints everything after `Generated:`) shows a clean date. The new line is a `#` comment, which both kiro-keybindings parsers skip. Bindings unchanged.

### Files Modified
- `etc/skel/.config/chadwm/keybindings.txt`

## 2026.06.30

### What Changed
- Removed the `update-system` keybinding (`ctrl + alt + shift + F1` and `super + ctrl + shift + F1`). `update-system` is a personal maintenance script that had slipped into ohmychadwm and propagated across every Kiro environment; it is not part of the shipped desktop, so the binding is gone. All cheatsheet `.txt` variants were updated to match.
- Deleted the generated `keybindings.html` / `keybindings.pdf` cheatsheets — these will be regenerated by a different process.
- **Grouped the `super + F1`–`F12` app-launchers into one contiguous ascending block** in the cheatsheet (they were scattered among the other launchers), per the new ordering rule in `/kiro-create-keybindings`.
- **Guardrail against shipping generated cheatsheets:** added a `.gitignore` rule for `keybindings.html`/`keybindings.pdf` plus an `up.sh` commit-guard that aborts the push if either is ever tracked — they are generated on demand by the kiro-keybindings app, never committed.

### Technical Details
- Removed the `#update` block (both binding pairs) from `sxhkd/sxhkdrc`, and deleted the matching lines from all three cheatsheet variants.

### Files Modified
- `etc/skel/.config/chadwm/sxhkd/sxhkdrc`
- `etc/skel/.config/chadwm/keybindings.txt`
- `etc/skel/.config/chadwm/keybindings-azerty.txt`
- `etc/skel/.config/chadwm/keybindings-qwerty.txt`
- `.gitignore`
- `up.sh`

### Files Removed
- `etc/skel/.config/chadwm/keybindings.html`
- `etc/skel/.config/chadwm/keybindings.pdf`

## 2026.06.08

### What Changed
- Rebound `Super + F9` from `lollypop` to `virt-manager`, matching the distro-wide change applied across all Kiro environments.

### Technical Details
- Edited the `Super + F9` entry in `chadwm/sxhkd/sxhkdrc` (comment + command). Updated both cheatsheet variants (`keybindings-azerty.txt`, `keybindings-qwerty.txt`) and copied the active AZERTY variant over `keybindings.txt`, then regenerated `keybindings.html` + `keybindings.pdf` via `kiro-keybindings-html.py`.

### Files Modified
- `etc/skel/.config/chadwm/sxhkd/sxhkdrc`
- `etc/skel/.config/chadwm/keybindings.txt`
- `etc/skel/.config/chadwm/keybindings-azerty.txt`
- `etc/skel/.config/chadwm/keybindings-qwerty.txt`
- `etc/skel/.config/chadwm/keybindings.html`
- `etc/skel/.config/chadwm/keybindings.pdf`

## 2026.06.02

### What Changed
- Brought `scripts/run.sh` in line with the new canonical [TWM autostart standard](/home/erik/Insync/Kiro/Kiro-HQ/AUTOSTART_TEMPLATE.md) (gold standard: ohmychadwm `run.sh`). The session-startup script is now documented, sectioned, and free of the accumulated rubbish — without changing which apps chadwm autostarts.
- Removed the dead cruft: the leading hardware-specific `#xrandr` dump, the commented `#xrdb`/`#xbacklight`/`#xset` lines, the wall of `#run xrandr` per-monitor variants, and the trailing pile of commented `#run insync/spotify/discord/...` app examples.
- Adopted the standard's `.fehbg`-restore wallpaper pattern: restore the user's last feh wallpaper if present, falling back to `chadwm1.png` (was: always force `chadwm1.png`).

### Technical Details
- Replaced the loose `function run { ... pgrep $1 ... }` helper with the canonical `run()` (POSIX `run() {`, exact-match `pgrep -x "$(basename "$1" | head -c 15)"`) — exact matching removes the need for any per-app special-casing.
- Added the documented header block and `# ──` section dividers in the standard order: header → run() → monitor → tray → compositor → keyboard → volume → wallpaper → status bar → WM loop.
- Preserved chadwm's documented per-WM exceptions: status bar stays `bar.sh` (not slstatus), compositor default stays fastcompmgr (toggle on `super + g`), and the chadwm-family WM-loop tail (`while type chadwm …`) is unchanged.
- Validated with `sh -n` (valid POSIX sh).

### Files Modified
- etc/skel/.config/chadwm/scripts/run.sh

## 2026.06.01

### What Changed
- Added a global keybinding `super + ctrl + s` that launches **kiro-keybindings**, the new searchable Qt6/PySide6 keybindings cheatsheet — a cross-desktop Kiro feature. This is the universal cheatsheet hotkey across all Kiro tiling window managers ("S" = Shortcuts; chosen because it's AZERTY-safe).

### Technical Details
- `sxhkd/sxhkdrc`: new binding added under the "SUPER + ... KEYS" section — `super + ctrl + s` → `kiro-keybindings`.
- `keybindings.txt`: fully regenerated by `/kiro-keybindings-all-twms`; the opener now appears under Applications & Launchers.

### Files Modified
- etc/skel/.config/chadwm/sxhkd/sxhkdrc
- etc/skel/.config/chadwm/keybindings.txt

## 2026.05.26

### What Changed
- Replaced picom with **fastcompmgr** as the compositor. Boot launch and the toggle now use fastcompmgr, and the compositor-toggle keybind moved to the unified `super + g` (was `super + p`).
- Relabeled the mislabeled `#Picom Toggle` comment on the `ctrl + alt + o` → `opera` binding to `#Opera` (it never toggled picom).

### Technical Details
- `scripts/run.sh`: `picom -b --config ~/.config/chadwm/picom/picom.conf &` (plus its 4 commented variants) → `fastcompmgr -c &`.
- `sxhkd/sxhkdrc`: toggle binding `super + p` → `super + g`, pointing at the renamed script; `#Opera` relabel.
- `scripts/picom-toggle.sh` renamed to `fastcompmgr-toggle.sh` (simple on/off toggle — fastcompmgr takes no config file; the old rofi config-picker is gone since there are no configs to pick).
- Deleted the now-unused `picom/` config folder (5 `.conf` variants).

### Files Modified
- etc/skel/.config/chadwm/scripts/run.sh
- etc/skel/.config/chadwm/sxhkd/sxhkdrc
- etc/skel/.config/chadwm/scripts/fastcompmgr-toggle.sh (created, replaces picom-toggle.sh)
- etc/skel/.config/chadwm/scripts/picom-toggle.sh (deleted)
- etc/skel/.config/chadwm/picom/ (deleted — 5 .conf files)

## 2026.05.24

### What Changed
- Renamed the desktop config folder `etc/skel/.config/arco-chadwm` → `etc/skel/.config/chadwm` as part of the Kiro de-brand for the new release. The `~/.config/chadwm` name is now consistent with the other window-manager skel dirs (`i3`, `bspwm`, `awesome`).
- Removed all remaining `arco`/`arcolinux` brand references: stripped `arcolinux.*` / `alci.online` URLs from script headers, dropped dead commented `arcolinux-welcome-app` / `arcolinux` wallpaper lines, renamed the screenshot filename prefix `ArcoLinux-` → `Kiro-`, and relabeled the conky header. (`archlinux` references to the base distro are intentionally kept.)

### Technical Details
- Folder moved with `git mv` to preserve history. The runtime chain (`chadwm.desktop` → `/usr/bin/exec-chadwm` → `run.sh`) is fully self-contained and references the path only via `~/.config/chadwm`; nothing is hardcoded in the compiled chadwm C source, so the rename is safe once every path reference is updated together.
- Path token `arco-chadwm` → `chadwm` rewritten across all 10 referencing files in one pass.
- Coordinated with ATT (`archlinux-tweak-tool-gtk4`): its `desktopr.py` desktop installer and the `npicom` shell aliases were updated to the new path in the same change set, reversing the earlier "never rename" decision recorded in ATT's memory.

### Files Modified
- etc/skel/.config/chadwm/ (renamed from arco-chadwm)
- usr/bin/exec-chadwm
- make-package.sh
- etc/skel/.bin/give-me-qwerty-be-chadwm
- etc/skel/.config/chadwm/scripts/{run.sh,picom-toggle.sh,bar.sh,keyhint}
- etc/skel/.config/chadwm/sxhkd/sxhkdrc
- etc/skel/.config/chadwm/launcher/launcher.sh
- etc/skel/.config/chadwm/cheatsheet.md
- etc/skel/.config/chadwm/conky/system-overview

## 2026.05.21

### What Changed
- Initial markdown scaffold added per the ecosystem MD-scaffold rule ([HQ/CLAUDE.md](/home/erik/Insync/Kiro/Kiro-HQ/CLAUDE.md#required-markdown-scaffold-every-repo)).
- Stubs created for `CHANGELOG.md`, `CLAUDE.md`, `IDEAS.md`, `TODO.md` (whichever were missing).
- README rewritten with real install/usage content (replaced earlier one-line stub) where applicable.

### Files Modified
- CHANGELOG.md (created)
- CLAUDE.md (created where missing)
- IDEAS.md (created where missing)
- TODO.md (created where missing)
- README.md (rewritten where it was a stub)
