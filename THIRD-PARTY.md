# 第三方组件 / Third-party components

`macos-desktop-pack.tar.gz` 内置并安装下列开源项目。它们**不受**本仓库 MIT 许可覆盖，各自遵循上游许可，版权归原作者所有。

The release asset bundles and installs the following open-source projects. They are **not** covered by this repository's MIT license and remain under their upstream licenses, with copyright held by their respective authors.

| 组件 / Component | 上游 / Upstream | 许可 / License | 用途 / Purpose |
| --- | --- | --- | --- |
| WhiteSur GTK Theme | https://github.com/vinceliuice/WhiteSur-gtk-theme | GPL-3.0 | GTK3 / GTK4 / libadwaita / GNOME Shell 主题 |
| WhiteSur Icon Theme | https://github.com/vinceliuice/WhiteSur-icon-theme | GPL-3.0 | 图标主题 / icon theme |
| WhiteSur Cursor | https://github.com/vinceliuice/WhiteSur-cursors | GPL-3.0 | 光标主题 / cursor theme |
| WhiteSur Wallpapers | https://github.com/vinceliuice/WhiteSur-wallpapers | GPL-3.0 | 壁纸包 / wallpaper pack |
| Blur My Shell | https://github.com/aunetx/blur-my-shell | GPL-3.0 | 顶栏与 Dock 毛玻璃 / blur effect |
| Rounded Window Corners Reborn | https://github.com/flexagoon/rounded-window-corners | GPL-3.0 | 窗口圆角 / rounded corners |
| User Themes | https://gitlab.gnome.org/GNOME/gnome-shell-extensions | GPL-2.0 | 允许加载 shell 主题 / load shell themes |
| Dart Sass | https://github.com/sass/dart-sass | MIT | 编译主题 SCSS |

## 说明 / Notes

- 各组件在其目录内保留原始 `LICENSE`、`COPYING` 或版权声明文件；二次分发时请一并保留。
  Each component keeps its original `LICENSE` / `COPYING` file inside its own directory; keep those files when redistributing.
- GPL-3.0 全文见 https://www.gnu.org/licenses/gpl-3.0.txt ；GPL-2.0 全文见 https://www.gnu.org/licenses/old-licenses/gpl-2.0.txt 。
  Full texts: GPL-3.0 at https://www.gnu.org/licenses/gpl-3.0.txt , GPL-2.0 at https://www.gnu.org/licenses/old-licenses/gpl-2.0.txt .
- 本仓库的安装脚本仅调用上述项目的官方安装流程，未修改其源码。
  The installer in this repository only invokes the upstream install flows and does not modify their sources.
