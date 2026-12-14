#!/bin/bash
# ============================================================
#  macOS 化 Ubuntu 桌面一键安装包 (WhiteSur + Blur My Shell + 圆角)
#  适配环境: Ubuntu 24.04 / GNOME Shell 46 / X11
#  用法:
#    bash install.sh                 # 标准安装(不改壁纸/显示器缩放)
#    bash install.sh --wallpaper     # 同时设置 WhiteSur 壁纸
#    bash install.sh --text-scale 1.5 --dock-size 56
#    bash install.sh --scale         # 尝试通过 DBus 设置显示器缩放(仅整数档可用)
#  卸载: 见 README.md 末尾
# ============================================================
set -u
PAYLOAD="$(cd "$(dirname "$0")" && pwd)/payload"
TEXT_SCALE="1.25"
DOCK_SIZE="56"
SET_WALLPAPER=0
SET_SCALE=0

while [ $# -gt 0 ]; do
  case "$1" in
    --wallpaper) SET_WALLPAPER=1 ;;
    --text-scale) TEXT_SCALE="$2"; shift ;;
    --dock-size) DOCK_SIZE="$2"; shift ;;
    --scale) SET_SCALE=1 ;;
    *) echo "未知参数: $1"; exit 1 ;;
  esac; shift
done

echo "==> 环境检查"
if ! command -v gnome-shell >/dev/null; then
  echo "  [!] 未检测到 GNOME Shell，此包仅适用于 GNOME 桌面"; exit 1
fi
GS_VER=$(gnome-shell --version | grep -o '[0-9]*\.[0-9]*' | head -1)
echo "  GNOME Shell: $GS_VER (本包按 46 制作, 其他版本扩展可能不兼容)"
SESSION_TYPE="${XDG_SESSION_TYPE:-}"
[ -z "$SESSION_TYPE" ] && SESSION_TYPE=$(loginctl show-session $(loginctl 2>/dev/null | awk 'NR==2{print $1}') -p Type 2>/dev/null | cut -d= -f2)
echo "  会话类型: ${SESSION_TYPE:-未知}"

# ---------- 1. 落盘主题/图标/GTK4 ----------
echo "==> 安装主题与图标"
mkdir -p "$HOME/.themes" "$HOME/.local/share/icons"
cp -r "$PAYLOAD/themes/WhiteSur-Dark" "$HOME/.themes/"
cp -r "$PAYLOAD/themes/WhiteSur-Light" "$HOME/.themes/"
cp -r "$PAYLOAD/icons/WhiteSur-dark"  "$HOME/.local/share/icons/"
cp -r "$PAYLOAD/icons/WhiteSur-light" "$HOME/.local/share/icons/"
cp -r "$PAYLOAD/icons/WhiteSur-cursors" "$HOME/.local/share/icons/"

echo "==> 安装 libadwaita (GTK4) 覆盖"
if [ -d "$HOME/.config/gtk-4.0" ]; then
  BAK="$HOME/.config/gtk-4.0.bak.$(date +%s)"
  cp -r "$HOME/.config/gtk-4.0" "$BAK" && echo "  已备份原 gtk-4.0 -> $BAK"
fi
mkdir -p "$HOME/.config/gtk-4.0"
cp -r "$PAYLOAD/gtk4/." "$HOME/.config/gtk-4.0/"

# ---------- 2. 安装扩展 ----------
echo "==> 安装 GNOME 扩展"
EXT_DIR="$HOME/.local/share/gnome-shell/extensions"
mkdir -p "$EXT_DIR"
rm -rf "$EXT_DIR/blur-my-shell@aunetx" "$EXT_DIR/rounded-window-corners@fxgn"
cp -r "$PAYLOAD/extensions/blur-my-shell@aunetx" "$EXT_DIR/"
cp -r "$PAYLOAD/extensions/rounded-window-corners@fxgn" "$EXT_DIR/"

# User Themes 是系统包, 缺失时提示
if [ ! -d "/usr/share/gnome-shell/extensions/user-theme@gnome-shell-extensions.gcampax.github.com" ]; then
  echo "  [!] 缺少系统扩展 User Themes (包名 gnome-shell-extensions)"
  echo "      请运行: sudo apt install -y gnome-shell-extensions  然后重跑本脚本"
fi

# ---------- 3. 应用 dconf / gsettings ----------
echo "==> 应用主题与桌面设置"
gsettings set org.gnome.desktop.interface gtk-theme 'WhiteSur-Dark'
gsettings set org.gnome.desktop.interface color-scheme 'prefer-dark'
gsettings set org.gnome.desktop.interface icon-theme 'WhiteSur-dark'
gsettings set org.gnome.desktop.interface cursor-theme 'WhiteSur-cursors'
gsettings set org.gnome.shell.extensions.user-theme name 'WhiteSur-Dark'
gsettings set org.gnome.desktop.wm.preferences button-layout 'close,minimize,maximize:'
gsettings set org.gnome.desktop.interface text-scaling-factor "$TEXT_SCALE"
# 性能档: 关闭过渡动画(云桌面视频流下操作更跟手); 想要 macOS 过渡动画可自行开启:
#   gsettings set org.gnome.desktop.interface enable-animations true
gsettings set org.gnome.desktop.interface enable-animations false

echo "==> 配置 Dock (底部居中/动态隐藏)"
gsettings set org.gnome.shell.extensions.dash-to-dock dock-position 'BOTTOM' 2>/dev/null
gsettings set org.gnome.shell.extensions.dash-to-dock dock-fixed false       2>/dev/null
gsettings set org.gnome.shell.extensions.dash-to-dock extend-height false    2>/dev/null
gsettings set org.gnome.shell.extensions.dash-to-dock dash-max-icon-size "$DOCK_SIZE" 2>/dev/null
gsettings set org.gnome.shell.extensions.dash-to-dock show-trash true        2>/dev/null

echo "==> 启用扩展"
ENABLED=$(gsettings get org.gnome.shell enabled-extensions)
NEW_LIST=$(python3 - "$ENABLED" << 'PYEOF'
import ast, sys, json
try: cur = ast.literal_eval(sys.argv[1])
except Exception: cur = []
add = ['user-theme@gnome-shell-extensions.gcampax.github.com',
       'blur-my-shell@aunetx',
       'rounded-window-corners@fxgn']
print(json.dumps(list(dict.fromkeys(cur + add))))
PYEOF
)
if [ -n "$NEW_LIST" ]; then
  gsettings set org.gnome.shell enabled-extensions "$NEW_LIST"
else
  gsettings set org.gnome.shell enabled-extensions "['user-theme@gnome-shell-extensions.gcampax.github.com', 'blur-my-shell@aunetx', 'rounded-window-corners@fxgn']"
fi

echo "==> 配置毛玻璃与圆角"
BMS_SCHEMA="$EXT_DIR/blur-my-shell@aunetx/schemas"
RWC_SCHEMA="$EXT_DIR/rounded-window-corners@fxgn/schemas"
if [ -d "$BMS_SCHEMA" ]; then
  glib-compile-schemas "$BMS_SCHEMA" 2>/dev/null
  # 性能档: 关闭应用窗口动态毛玻璃(最贵的 GPU 开销), 保留面板/Dock/概览静态模糊
  GSETTINGS_SCHEMA_DIR="$BMS_SCHEMA/" gsettings set org.gnome.shell.extensions.blur-my-shell.applications blur false 2>/dev/null
  # 模糊半径 30 -> 15, 降低 GPU 负载
  PIPES=$(GSETTINGS_SCHEMA_DIR="$BMS_SCHEMA/" gsettings get org.gnome.shell.extensions.blur-my-shell pipelines 2>/dev/null)
  if [ -n "$PIPES" ]; then
    GSETTINGS_SCHEMA_DIR="$BMS_SCHEMA/" gsettings set org.gnome.shell.extensions.blur-my-shell pipelines \
      "$(echo "$PIPES" | sed "s/'unscaled_radius': <30>/'unscaled_radius': <15>/g")" 2>/dev/null
  fi
  echo "  毛玻璃: 应用窗口动态模糊=关, 模糊半径=15(性能档)"
fi
if [ -d "$RWC_SCHEMA" ]; then
  glib-compile-schemas "$RWC_SCHEMA" 2>/dev/null
  GSETTINGS_SCHEMA_DIR="$RWC_SCHEMA/" gsettings set org.gnome.shell.extensions.rounded-window-corners-reborn global-rounded-corner-settings "{'padding': <{'left': <uint32 1>, 'right': <uint32 1>, 'top': <uint32 1>, 'bottom': <uint32 1>}>, 'keepRoundedCorners': <{'maximized': <true>, 'fullscreen': <false>}>, 'borderRadius': <uint32 14>, 'smoothing': <0>, 'borderColor': <[0.5, 0.5, 0.5, 1.0]>, 'enabled': <true>}" 2>/dev/null \
    && echo "  窗口圆角 14px(最大化保留): 开" || echo "  [!] rounded-corners schema 未生效(登录后会自动可用)"
fi

# ---------- 4. 可选项 ----------
if [ "$SET_WALLPAPER" = "1" ]; then
  echo "==> 设置壁纸"
  mkdir -p "$HOME/Pictures/Wallpapers"
  cp "$PAYLOAD/wallpaper/WhiteSur-dark.jpg" "$HOME/Pictures/Wallpapers/"
  WURI="file://$HOME/Pictures/Wallpapers/WhiteSur-dark.jpg"
  gsettings set org.gnome.desktop.background picture-uri "$WURI"
  gsettings set org.gnome.desktop.background picture-uri-dark "$WURI"
  gsettings set org.gnome.desktop.background picture-options 'zoom'
fi

if [ "$SET_SCALE" = "1" ]; then
  echo "==> 尝试设置显示器缩放(仅整数档在部分云桌面可用)"
  if command -v gdbus >/dev/null && [ -n "${DBUS_SESSION_BUS_ADDRESS:-}" ]; then
    STATE=$(gdbus call --session --dest org.gnome.Mutter.DisplayConfig --object-path /org/gnome/Mutter/DisplayConfig --method org.gnome.Mutter.DisplayConfig.GetCurrentState 2>/dev/null)
    SERIAL=$(echo "$STATE" | sed 's/^(uint32 \([0-9]*\),.*/\1/')
    CONN=$(echo "$STATE" | grep -o "('[^']*'" | head -1 | tr -d "('")
    gdbus call --session --dest org.gnome.Mutter.DisplayConfig --object-path /org/gnome/Mutter/DisplayConfig \
      --method org.gnome.Mutter.DisplayConfig.ApplyMonitorsConfig "$SERIAL" 2 \
      "[(0, 0, $TEXT_SCALE, uint32 0, true, [('$CONN', '', {})])]" "{}" >/dev/null 2>&1 \
      && echo "  缩放 $TEXT_SCALE 已提交(若被云桌面拦截会自动回落)" || echo "  [!] 提交失败, 请用显示设置/云终端悬浮球调整"
    sleep 1; DISPLAY="${DISPLAY:-:0}" xdotool key Return 2>/dev/null
  else
    echo "  [!] 无会话 DBus, 跳过"
  fi
fi

# ---------- 5. 让设置生效 ----------
echo ""
echo "=============================================="
echo " 安装完成!"
echo " 让全部效果生效请执行其一:"
echo "   1) 注销并重新登录 (最稳妥)"
if [ "$SESSION_TYPE" = "x11" ]; then
  echo "   2) 按 Alt+F2, 输入 r 回车 (X11 软重启)"
fi
echo "=============================================="
if [ "$SESSION_TYPE" = "x11" ] && [ "${AUTO_RESTART:-0}" = "1" ]; then
  echo "3 秒后自动重启 GNOME Shell..."
  sleep 3; killall -3 gnome-shell
fi
