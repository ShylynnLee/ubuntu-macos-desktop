# Ubuntu macOS Desktop

[简体中文](README.md) ｜ **English**

One command turns Ubuntu 24.04 GNOME into a macOS-style desktop — frosted glass, rounded windows, bottom Dock, traffic-light buttons — and one command reverts everything.

> **Download**: grab `macos-desktop-pack.tar.gz` from the [Releases](../../releases) page.

---

## What you get

![Main desktop: macOS-style desktop on Ubuntu 24.04 GNOME](images/main-interface.png)

> Real screenshot of the main desktop (Ubuntu 24.04 + GNOME 46, X11, 1872×1046): frosted-glass top bar with Apple-style logo, bottom-centered Dock, WhiteSur wallpaper and icon theme, desktop folder icons on the left.

| Item | Result |
| --- | --- |
| Windows | 14px rounded corners with macOS-style shadow and border |
| Top bar | Frosted glass, Apple-style logo at top-left |
| Dock | Bottom-centered, 56px icons, magnify on hover |
| Window buttons | Red/yellow/green on the **left** (close / minimize / maximize) |
| Theme | WhiteSur-Dark across GTK3 / GTK4 / libadwaita / GNOME Shell |
| Icons | WhiteSur icon theme |
| Cursor | macOS-style cursor set |
| Wallpapers | WhiteSur wallpaper pack |
| Motion | UI transition animations disabled for a snappier feel |
| Text | 125% text scaling (1x UI plus larger fonts for legibility) |

## Requirements

- Ubuntu 24.04 LTS (GNOME 46)
- X11 or Wayland
- `curl`, `tar`, `git`, and `sassc` (or the bundled Dart Sass)
- **No root required** — everything installs into your home directory
- At least 4 GB free disk space

## Install

```bash
tar xzf macos-desktop-pack.tar.gz
cd macos-desktop-pack
./install.sh -l --round
```

Log out and back in (or reboot) afterwards.

| Flag | Meaning |
| --- | --- |
| `-l` | User-level install; writes nothing outside your home, no sudo |
| `--round` | Enable rounded window corners |

The first run compiles and installs themes and extensions, roughly 3–8 minutes.

## Performance profile

The pack ships with the performance profile enabled — tuned for cloud desktops, virtual GPUs and low-end machines:

- Live blur for application windows: **off** (top bar and Dock keep their blur)
- Blur radius: 30 → **15** (about half the GPU cost)
- UI transition animations: **off**

On a discrete GPU, restore the heavier glass effect by setting the blur radius back to `30` in `install.sh` and re-enabling application blur in `blur-my-shell`.

## Uninstall

```bash
cd macos-desktop-pack
./uninstall.sh
```

Removes themes, icons, cursors and extensions, restores the previous dconf appearance settings, and recovers libadwaita configuration from backup.

## Known limitations

- **X11 fractional scaling**: some virtual GPUs (for example Alibaba Wuying's `ASP-DUMMY`) reject CRTC transforms, so `RRSetCrtcTransform` returns `BadValue` and only 100% / 200% UI scaling is available. The pack therefore uses 1x UI with 125% text scaling. Physical machines usually allow 125% / 150%.
- **GNOME only**: KDE, XFCE and others are not supported.
- **Extensions are tied to GNOME versions**: Blur My Shell v78 and Rounded Window Corners Reborn (tag 12) cover GNOME 44–48. Run `uninstall.sh` before a major GNOME upgrade.

## Credits & license

Bundled third-party components remain under their own licenses (see [THIRD-PARTY.md](THIRD-PARTY.md)). The scripts and documentation in this repository are released under the MIT license.

---

## Repository layout

```
.
├── README.md          # Chinese README (default)
├── README.en.md       # this file
├── images/            # screenshots used by the README
├── LICENSE            # MIT (covers this repo's scripts and docs only)
├── THIRD-PARTY.md     # bundled components and their licenses
├── publish.sh         # one-shot publisher: create repo + push + release
└── scripts/
    ├── install.sh     # extracted from the pack
    └── uninstall.sh
```

The tarball `macos-desktop-pack.tar.gz` contains ~20k prebuilt files (themes, icons, extensions), so it is distributed as a Release asset rather than committed to git.
