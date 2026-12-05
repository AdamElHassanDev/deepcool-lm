#!/bin/bash
# Installs the deepcool-lm service, CLI and desktop app from this checkout.
#   sudo ./install.sh        # interactive
#   sudo ./install.sh -y     # accept defaults (enable + start the service)
set -e

APP_ID="io.github.adamelhassan.DeepCoolLM"
ASSUME_YES=0
[ "$1" = "-y" ] && ASSUME_YES=1

ask() {  # ask "question" -> 0 for yes (default yes)
    if [ "$ASSUME_YES" = 1 ]; then return 0; fi
    read -p "$1 (Y/n) " -n 1 -r; echo
    [[ ! $REPLY =~ ^[Nn]$ ]]
}

echo "=========================================="
echo "  DeepCool LM — installer"
echo "=========================================="
echo ""

if [ "$EUID" -ne 0 ]; then
    echo "❌ Please run as root: sudo ./install.sh"
    exit 1
fi

cd "$(dirname "$(readlink -f "$0")")"
for f in deepcool-lm deepcool-lm-gui deepcool-lm.service "data/$APP_ID.desktop"; do
    if [ ! -f "$f" ]; then
        echo "❌ $f not found — run this from a clone of the repository."
        exit 1
    fi
done

# Dependency hints (not fatal)
missing=()
python3 -c "import usb, psutil, PIL" 2>/dev/null || missing+=("python: pyusb psutil pillow")
python3 -c "import gi; gi.require_version('Gtk','4.0'); gi.require_version('Adw','1')" 2>/dev/null \
    || missing+=("desktop app: PyGObject + GTK 4 + libadwaita")
command -v ffmpeg >/dev/null || missing+=("video playback: ffmpeg")
if [ ${#missing[@]} -gt 0 ]; then
    echo "⚠️  Missing dependencies:"
    printf '     - %s\n' "${missing[@]}"
    echo "   Fedora: sudo dnf install python3-pyusb python3-psutil python3-pillow python3-gobject gtk4 libadwaita ffmpeg"
    echo "   Arch:   sudo pacman -S python-pyusb python-psutil python-pillow python-gobject gtk4 libadwaita ffmpeg"
    echo "   Debian/Ubuntu: sudo apt install python3-usb python3-psutil python3-pil python3-gi gir1.2-adw-1 ffmpeg"
    echo ""
fi

if ! lsusb 2>/dev/null | grep -q "3633:0026"; then
    echo "⚠️  No Deepcool LM display detected (USB 3633:0026). Installing anyway."
fi

# Older standalone video-loop services fight over the display.
for svc in lm360.service deepcool-lm-video-loop.service; do
    if systemctl is-enabled --quiet "$svc" 2>/dev/null || systemctl is-active --quiet "$svc" 2>/dev/null; then
        echo "🛑 Disabling conflicting $svc"
        systemctl disable --now "$svc" 2>/dev/null || true
    fi
done

systemctl stop deepcool-lm.service 2>/dev/null || true

echo "📦 Installing files..."
install -Dm755 deepcool-lm /usr/local/bin/deepcool-lm
install -Dm755 deepcool-lm-gui /usr/local/bin/deepcool-lm-gui
install -Dm644 deepcool-lm.service /etc/systemd/system/deepcool-lm.service
install -Dm644 "data/$APP_ID.desktop" "/usr/local/share/applications/$APP_ID.desktop"
install -Dm644 "data/icons/hicolor/scalable/apps/$APP_ID.svg" \
    "/usr/local/share/icons/hicolor/scalable/apps/$APP_ID.svg"
command -v update-desktop-database >/dev/null && update-desktop-database -q /usr/local/share/applications || true
command -v gtk-update-icon-cache >/dev/null && gtk-update-icon-cache -q -t /usr/local/share/icons/hicolor || true
systemctl daemon-reload
echo "✓ Installed service, CLI (deepcool-lm) and app (DeepCool LM)"

if ask "Enable the service at boot?"; then
    systemctl enable deepcool-lm.service
fi
if ask "Start the service now?"; then
    systemctl restart deepcool-lm.service
    sleep 1
    if systemctl is-active --quiet deepcool-lm.service; then
        echo "✓ Service running"
    else
        echo "❌ Service failed to start — see: journalctl -u deepcool-lm -n 50"
    fi
fi

echo ""
echo "Done! Open \"DeepCool LM\" from your app menu, or run: deepcool-lm-gui"
