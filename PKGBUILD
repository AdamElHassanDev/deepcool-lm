# Maintainer: Adam El-Hassan <268242640+AdamElHassanDev@users.noreply.github.com>
# Based on deepcool-lm by dlock (https://github.com/daedlock/deepcool-lm)
pkgname=deepcool-lm
pkgver=2.0.0
pkgrel=1
pkgdesc="Service, CLI and desktop app for Deepcool LM series AIO cooler displays (tested on LM360)"
arch=('any')
url="https://github.com/AdamElHassanDev/deepcool-lm"
license=('MIT')
depends=(
    'python'
    'python-pyusb'
    'python-psutil'
    'python-pillow'
    'python-gobject'
    'python-cairo'
    'gtk4'
    'libadwaita'
    'ffmpeg'
    'lm_sensors'
)
optdepends=(
    'python-nvidia-ml-py: low-overhead NVIDIA GPU temp/util/VRAM via NVML (otherwise falls back to nvidia-smi)'
    'ttf-montserrat: nicer numerals on the dashboard (falls back to DejaVu Sans)'
)
backup=('etc/systemd/system/deepcool-lm.service')
install=deepcool-lm.install
# Build from a checkout of the repository: run `makepkg -si` next to this file.
source=(
    "deepcool-lm"
    "deepcool-lm-gui"
    "deepcool-lm.service"
)
sha256sums=('SKIP' 'SKIP' 'SKIP')

package() {
    local app=io.github.adamelhassan.DeepCoolLM
    install -Dm755 "${srcdir}/deepcool-lm" "${pkgdir}/usr/local/bin/deepcool-lm"
    install -Dm755 "${srcdir}/deepcool-lm-gui" "${pkgdir}/usr/local/bin/deepcool-lm-gui"
    install -Dm644 "${srcdir}/deepcool-lm.service" "${pkgdir}/etc/systemd/system/deepcool-lm.service"
    install -Dm644 "${startdir}/data/${app}.desktop" "${pkgdir}/usr/share/applications/${app}.desktop"
    install -Dm644 "${startdir}/data/icons/hicolor/scalable/apps/${app}.svg" "${pkgdir}/usr/share/icons/hicolor/scalable/apps/${app}.svg"
}
