#!/bin/bash
# 卸载 macOS 化桌面 (还原 GNOME 默认观感)
set -u
echo "==> 还原 dconf 设置"
gsettings reset org.gnome.desktop.interface gtk-theme
gsettings reset org.gnome.desktop.interface color-scheme
gsettings reset org.gnome.desktop.interface icon-theme
gsettings reset org.gnome.desktop.interface cursor-theme
gsettings reset org.gnome.desktop.interface text-scaling-factor
gsettings reset org.gnome.desktop.wm.preferences button-layout
gsettings reset org.gnome.shell.extensions.user-theme name 2>/dev/null
gsettings reset org.gnome.shell.extensions.dash-to-dock dock-position 2>/dev/null
gsettings reset org.gnome.shell.extensions.dash-to-dock dock-fixed 2>/dev/null
gsettings reset org.gnome.shell.extensions.dash-to-dock extend-height 2>/dev/null
gsettings reset org.gnome.shell.extensions.dash-to-dock dash-max-icon-size 2>/dev/null

echo "==> 禁用并移除扩展"
ENABLED=$(gsettings get org.gnome.shell enabled-extensions)
NEW_LIST=$(python3 - "$ENABLED" << 'PYEOF'
import ast, sys, json
try: cur = ast.literal_eval(sys.argv[1])
except Exception: cur = []
drop = {'blur-my-shell@aunetx', 'rounded-window-corners@fxgn'}
print(json.dumps([x for x in cur if x not in drop]))
PYEOF
)
[ -n "$NEW_LIST" ] && gsettings set org.gnome.shell enabled-extensions "$NEW_LIST"
rm -rf "$HOME/.local/share/gnome-shell/extensions/blur-my-shell@aunetx" \
       "$HOME/.local/share/gnome-shell/extensions/rounded-window-corners@fxgn"

echo "==> 移除主题文件"
rm -rf "$HOME/.themes/WhiteSur-Dark" "$HOME/.themes/WhiteSur-Light"
rm -rf "$HOME/.local/share/icons/WhiteSur-dark" "$HOME/.local/share/icons/WhiteSur-light" "$HOME/.local/share/icons/WhiteSur-cursors"
if ls -d "$HOME"/.config/gtk-4.0.bak.* >/dev/null 2>&1; then
  BAK=$(ls -d "$HOME"/.config/gtk-4.0.bak.* | sort | tail -1)
  rm -rf "$HOME/.config/gtk-4.0" && mv "$BAK" "$HOME/.config/gtk-4.0"
  echo "    libadwaita 已还原自 $BAK"
else
  gsettings reset org.gnome.desktop.interface gtk-theme
fi
echo "==> 完成, 请注销重登或 Alt+F2 输入 r (X11)"
