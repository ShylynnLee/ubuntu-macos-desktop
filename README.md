# Ubuntu macOS Desktop

One command turns Ubuntu 24.04 GNOME into a macOS-style desktop — frosted glass, rounded windows, bottom Dock, traffic-light buttons — and one command reverts everything.

一条命令把 Ubuntu 24.04 的 GNOME 桌面变成 macOS 风格：透明毛玻璃、圆角窗口、底部居中 Dock、红黄绿窗口按钮。附一键还原。

> **下载 / Download**：请到 [Releases](../../releases) 页面下载 `macos-desktop-pack.tar.gz`。

---

## 中文

### 效果

![主界面：Ubuntu 24.04 GNOME 的 macOS 风格桌面](images/main-interface.png)

> 主界面实拍（Ubuntu 24.04 + GNOME 46，X11，1872×1046）：透明毛玻璃顶栏与左上角 Apple 风格 Logo、底部居中 Dock、WhiteSur 壁纸图标主题、左侧桌面文件夹图标。

| 外观项 | 效果 |
| --- | --- |
| 窗口 | 14px 圆角，macOS 风格投影与描边 |
| 顶栏 | 透明毛玻璃，左上角 Apple 风格 Logo |
| Dock | 底部居中，56px 图标，悬停放大 |
| 窗口按钮 | 红黄绿三色按钮在**左侧**（关闭 / 最小化 / 最大化） |
| 主题 | WhiteSur-Dark，覆盖 GTK3 / GTK4 / libadwaita / GNOME Shell |
| 图标 | WhiteSur 图标主题 |
| 光标 | macOS 风格光标 |
| 壁纸 | WhiteSur 壁纸包 |
| 动效 | 界面过渡动画关闭，操作更跟手 |
| 字体 | 125% 文本缩放（界面 1x + 字体放大，兼顾清晰度） |

### 环境要求

- Ubuntu 24.04 LTS（GNOME 46）
- X11 或 Wayland 均可
- 已安装 `curl`、`tar`、`git`、`sassc`（或本包自带的 Dart Sass）
- **不需要 root**：全部为当前用户级安装
- 建议预留 4 GB 以上磁盘空间

### 安装

```bash
tar xzf macos-desktop-pack.tar.gz
cd macos-desktop-pack
./install.sh -l --round
```

安装完成后**注销并重新登录**（或重启）即可看到效果。

| 参数 | 作用 |
| --- | --- |
| `-l` | 用户级安装，不写系统目录、不需要 sudo |
| `--round` | 启用圆角窗口效果 |

首次执行需要编译并安装主题与扩展，约 3–8 分钟。

### 性能档

安装包默认已开启性能档，适合云桌面、虚拟显卡和低配机器：

- 应用窗口的实时毛玻璃：**关闭**（仅保留顶栏与 Dock 的模糊）
- 模糊半径：30 → **15**（约减半 GPU 开销）
- 界面过渡动画：**关闭**

如果你在本地独立显卡上想要更重的毛玻璃观感，把 `install.sh` 里的模糊半径改回 `30`，并重新打开 `blur-my-shell` 的应用窗口模糊开关即可。

### 卸载还原

```bash
cd macos-desktop-pack
./uninstall.sh
```

会移除主题、图标、光标与扩展，还原 dconf 外观设置，并从备份恢复 libadwaita 配置，桌面回到安装前的状态。

### 已知限制

- **X11 分数缩放**：部分虚拟显卡（如无影云 `ASP-DUMMY`）不支持 CRTC 变换，`RRSetCrtcTransform` 直接返回 `BadValue`，界面缩放只能使用 100% / 200%。本包因此采用 1x 界面 + 125% 字体缩放的折中方案。物理机通常可用 125% / 150%。
- **仅支持 GNOME**：KDE、XFCE 等桌面环境不适用。
- **扩展与 GNOME 版本绑定**：Blur My Shell v78 与 Rounded Window Corners Reborn（tag 12）覆盖 GNOME 44–48；升级 GNOME 大版本前建议先执行 `uninstall.sh`。

### 组件与许可

本包内置并安装以下第三方组件，版权归各自作者所有：

| 组件 | 作者 | 许可 |
| --- | --- | --- |
| WhiteSur GTK / Icon / Cursor / Wallpaper | vinceliuice | GPL-3.0 |
| Blur My Shell | aunetx | GPL-3.0 |
| Rounded Window Corners Reborn | flexagoon | GPL-3.0 |
| User Themes | GNOME 项目 | GPL-2.0 |

详见 [THIRD-PARTY.md](THIRD-PARTY.md)。本仓库内的脚本与文档采用 MIT 许可。

---

## English

### What you get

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

### Requirements

- Ubuntu 24.04 LTS (GNOME 46)
- X11 or Wayland
- `curl`, `tar`, `git`, and `sassc` (or the bundled Dart Sass)
- **No root required** — everything installs into your home directory
- At least 4 GB free disk space

### Install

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

### Performance profile

The pack ships with the performance profile enabled — tuned for cloud desktops, virtual GPUs and low-end machines:

- Live blur for application windows: **off** (top bar and Dock keep their blur)
- Blur radius: 30 → **15** (about half the GPU cost)
- UI transition animations: **off**

On a discrete GPU, restore the heavier glass effect by setting the blur radius back to `30` in `install.sh` and re-enabling application blur in `blur-my-shell`.

### Uninstall

```bash
cd macos-desktop-pack
./uninstall.sh
```

Removes themes, icons, cursors and extensions, restores the previous dconf appearance settings, and recovers libadwaita configuration from backup.

### Known limitations

- **X11 fractional scaling**: some virtual GPUs (for example Alibaba Wuying's `ASP-DUMMY`) reject CRTC transforms, so `RRSetCrtcTransform` returns `BadValue` and only 100% / 200% UI scaling is available. The pack therefore uses 1x UI with 125% text scaling. Physical machines usually allow 125% / 150%.
- **GNOME only**: KDE, XFCE and others are not supported.
- **Extensions are tied to GNOME versions**: Blur My Shell v78 and Rounded Window Corners Reborn (tag 12) cover GNOME 44–48. Run `uninstall.sh` before a major GNOME upgrade.

### Credits & license

Bundled third-party components remain under their own licenses (see [THIRD-PARTY.md](THIRD-PARTY.md)). The scripts and documentation in this repository are released under the MIT license.

---

## 目录结构 / Repository layout

```
.
├── README.md          # 本文件 / this file
├── images/            # README 截图 / screenshots
├── LICENSE            # MIT（仅覆盖本仓库脚本与文档 / covers repo code only）
├── THIRD-PARTY.md     # 第三方组件与许可 / bundled components
├── publish.sh         # 一键建仓 + 推送 + 发 Release / one-shot publisher
└── scripts/
    ├── install.sh     # 从 tar.gz 提取 / extracted from the pack
    └── uninstall.sh
```

`macos-desktop-pack.tar.gz` 含约 2 万个已编译文件（主题、图标、扩展），因此不进仓库，只作为 Release 附件分发。
The tarball contains ~20k prebuilt files (themes, icons, extensions), so it is distributed as a Release asset rather than committed to git.
