<div align="center">

<img src="data/icons/hicolor/scalable/apps/io.github.adamelhassan.DeepCoolLM.svg" width="96" alt="DeepCool LM icon">

# DeepCool LM for Linux

**The Linux app for your Deepcool LM cooler's display.**<br>
Live stats on a dashboard you design, photos, slideshows and trimmed video loops, all without Windows.

[![License: MIT](https://img.shields.io/badge/license-MIT-blue.svg)](#license)
![Platform: Linux](https://img.shields.io/badge/platform-Linux-informational)
![Python 3](https://img.shields.io/badge/python-3-3776AB)
![GTK4 + libadwaita](https://img.shields.io/badge/GTK4-libadwaita-4A86CF)

<img src="docs/promo.gif" width="720" alt="20-second demo of DeepCool LM">

<sub>🔊 <a href="https://github.com/AdamElHassanDev/deepcool-lm/raw/main/docs/promo.mp4">Download the demo with sound (MP4)</a></sub>

</div>

---

## Contents

- [What it does](#what-it-does)
- [Screenshots](#screenshots)
- [Installation](#installation)
- [How to use](#how-to-use)
- [Command line](#command-line)
- [Running from source and building](#running-from-source-and-building)
- [How it works](#how-it-works)
- [Troubleshooting](#troubleshooting)
- [Credits](#credits)

## What it does

Deepcool LM series AIO coolers (LM360, LM240, …) have a 320×240 screen on the pump, but DeepCool's software only runs on Windows. This project gives you a background service that drives the screen from the moment your PC boots, a command-line tool, and a desktop app to change what it shows.

<table>
<tr>
<td width="50%" valign="top">

### 📊 A stats dashboard you design
Drag widgets around a live preview and drag their corners to resize them. Show CPU and GPU load, memory, VRAM, power draw, CPU/GPU temperatures and a clock, each as a glowing ring gauge or a compact card. Every change reaches the cooler instantly.

</td>
<td width="50%">
<img src="docs/dashboard-live.gif" alt="The live dashboard updating on the cooler">
</td>
</tr>
<tr>
<td width="50%">
<img src="docs/editor-demo.gif" alt="Dragging and resizing a widget in the layout editor">
</td>
<td width="50%" valign="top">

### 🖱️ Drag. Resize. It's live.
Widgets snap to a grid, can overlap, and can be brought to the front. Arrow keys nudge the selected widget. *Reset* returns you to the default layout at any time.

</td>
</tr>
</table>

- 🎬 **Video loops.** Pick any clip and drag the yellow handles on the filmstrip to trim it to the exact part you want. Short loops play seamlessly from memory.
- 🖼️ **Photos and slideshows.** Show one picture or up to 100, with your choice of seconds per image and a smooth crossfade. *Fill* crops to the screen; *Fit* letterboxes.
- 🎨 **Solid colours.** Twelve presets plus a custom picker. Black makes a tidy "screen off".
- 🖥️ **Classic layout.** The Windows-style DeepCool temperature screen is one click away.
- 🪞 **Live mirror.** The app's sidebar shows exactly what the cooler is displaying right now.
- 🔁 **Works from boot.** The service starts with your PC and brings back your last dashboard, slideshow, video or colour. You don't need the app open.
- 🔌 **Hardware support.** AMD and Intel CPUs, AMD GPUs (sysfs) and NVIDIA GPUs (NVML or `nvidia-smi`).

## Screenshots

| Stats dashboard editor | Trimmed video loops |
| --- | --- |
| ![The Stats page with the layout editor](docs/app-stats.png) | ![The Video page with the trim filmstrip](docs/app-video.png) |
| **Images and slideshows** | **Solid colours** |
| ![The Images page with slideshow settings](docs/app-images.png) | ![The Color page with swatches](docs/app-color.png) |

**On the cooler:** the default dashboard, a custom layout you could build in a minute, and the classic layout.

| Default dashboard | Custom layout | Classic layout |
| --- | --- | --- |
| ![Default dashboard](docs/dashboard.png) | ![A custom layout with a clock, three rings and temperature cards](docs/custom-layout.png) | ![Classic Windows-style layout](docs/classic.png) |

## Installation

> Tested on the **LM360** (Fedora, KDE Plasma). Other LM models with USB ID `3633:0026` (LM240, LM280, …) should work but are untested. Reports are welcome!

### 1. Install the dependencies

```bash
# Fedora
sudo dnf install lm_sensors python3-pyusb python3-psutil python3-pillow \
                 python3-gobject gtk4 libadwaita ffmpeg

# Arch Linux
sudo pacman -S lm_sensors python-pyusb python-psutil python-pillow \
               python-gobject python-cairo gtk4 libadwaita ffmpeg

# Ubuntu / Debian (the app needs libadwaita 1.7 or newer)
sudo apt install lm-sensors python3-usb python3-psutil python3-pil \
                 python3-gi python3-gi-cairo gir1.2-adw-1 ffmpeg
```

Optional extras:
- **Montserrat font:** used for the dashboard's numbers; it falls back to DejaVu Sans.
- **`nvidia-ml-py`:** cheaper, faster NVIDIA readings.

### 2. Install DeepCool LM

```bash
git clone https://github.com/AdamElHassanDev/deepcool-lm.git
cd deepcool-lm
sudo ./install.sh        # or: sudo ./install.sh -y  to accept the defaults
```

This installs the background service (`deepcool-lm.service`), the `deepcool-lm` command and the **DeepCool LM** app in your application menu. Say yes when the installer asks to enable the service at boot and start it now (`-y` does both); the screen then switches to the dashboard straight away.

### 3. Set up the temperature sensors (first time only)

```bash
sudo sensors-detect     # answer YES to save the configuration
sudo systemctl enable --now lm_sensors
```

### Updating and uninstalling

```bash
git pull && sudo ./install.sh -y    # update
sudo ./uninstall.sh                 # remove everything, including saved settings
```

## How to use

Open **DeepCool LM** from your app menu, or run `deepcool-lm-gui`. The app runs as your normal user; no password is needed to change the screen.

Choose what to show with the four cards at the top. The card marked **LIVE** is what the cooler is showing now.

| Mode | How to use it |
| --- | --- |
| **Stats** | Pick **Custom Dashboard** or **Classic**. Press **Add Widget** and choose a metric. Drag a widget to move it and drag a corner to resize it. Use the controls under the editor to change its metric, switch between ring and card, bring it to the front or delete it. |
| **Images** | Press **Add Images** (or drop files onto the window). One image is shown as-is; several become a slideshow. Set the seconds per image, crossfade and fill or fit, then press **Show on Cooler**. |
| **Video** | Press **Choose Video**, then drag the yellow handles on the filmstrip to set the start and end. Drag the highlighted middle to move the whole range. Pick fill or fit and the frame rate, then press **Play on Cooler**. |
| **Color** | Click a swatch, or choose a custom colour. |

**Tips**
- Drop an image or video file anywhere on the window to open it in the right mode.
- The **− Brightness +** buttons under the live mirror dim or brighten the screen.
- **Power Estimate** (Stats page): Linux can measure CPU package power (RAPL) and GPU board power, but nothing measures the whole PC. The power widget shows CPU + GPU plus an allowance you set for drives, fans and the motherboard. You can also set the wattage at which the bar is full.
- If the service isn't running, a banner offers to start it.

**Keyboard shortcuts** (layout editor)

| Action | Keys |
| --- | --- |
| Move the selected widget | Arrow keys |
| Nudge by 1 pixel | Shift + Arrow keys |
| Remove the selected widget | Delete |
| Quit | Ctrl + Q |

## Command line

The `deepcool-lm` command talks to the running service, so it never fights the app over the screen:

```bash
deepcool-lm monitor                      # switch back to the stats dashboard
deepcool-lm image ~/Pictures/photo.jpg   # show an image
deepcool-lm solid --color 0 0 0          # solid colour (black = screen "off")
deepcool-lm brightness up                # or: down
deepcool-lm invert on                    # colour negative of everything (off / toggle)
```

`deepcool-lm monitor` also accepts `--interval` (seconds between updates), `--layout usage|classic`, `--extra-watts` and `--power-max`. A layout saved from the app takes precedence over `--layout`.

If the service isn't running, `sudo deepcool-lm monitor` runs the display in the foreground instead.

### Managing the service

```bash
sudo systemctl status deepcool-lm      # is it running?
sudo journalctl -u deepcool-lm -f      # follow the log
sudo systemctl restart deepcool-lm     # restart it
```

## Running from source and building

There's nothing to compile: the service, CLI and app are plain Python scripts. The installer copies them into `/usr/local/bin`.

### Run the app from a checkout

With the dependencies installed, run the app straight from the repository. It uses the `deepcool-lm` script next to it and talks to the installed service:

```bash
./deepcool-lm-gui
```

### Develop without a cooler

The service can run against a simulated cooler, without root and without touching the real service. Run it in one terminal:

```bash
export DEEPCOOL_LM_SOCKET=/tmp/deepcool-lm-dev.sock
export DEEPCOOL_LM_STATE_DIR=/tmp/deepcool-lm-dev
mkdir -p "$DEEPCOOL_LM_STATE_DIR"
./deepcool-lm monitor --fake-device
```

Then run the app or CLI with the same two variables in a second terminal. Everything works, including the live mirror:

```bash
export DEEPCOOL_LM_SOCKET=/tmp/deepcool-lm-dev.sock
./deepcool-lm-gui
./deepcool-lm solid --color 255 0 0
```

| Variable | Purpose | Default |
| --- | --- | --- |
| `DEEPCOOL_LM_SOCKET` | Path of the service's control socket | `/var/run/deepcool-lm.sock` |
| `DEEPCOOL_LM_STATE_DIR` | Where the service saves its state | `/var/lib/deepcool-lm` |
| `DEEPCOOL_LM_DRIVER` | `deepcool-lm` script the app should load | next to the app, then `/usr/local/bin`, then `/usr/bin` |

### Arch Linux package

From a checkout, `makepkg -si` builds and installs a package from the included `PKGBUILD`. This path hasn't been tested yet.

## How it works

```mermaid
flowchart LR
    App["DeepCool LM app<br/>(GTK4, runs as you)"] -- JSON over a<br/>Unix socket --> Service
    CLI["deepcool-lm CLI"] -- JSON over a<br/>Unix socket --> Service
    Service["deepcool-lm.service<br/>(systemd, root)"] -- USB bulk frames --> Cooler["LM cooler display<br/>320×240"]
    Sensors["Sensors<br/>psutil · lm_sensors · RAPL<br/>amdgpu sysfs · NVML"] --> Service
    Service -- decodes video as<br/>the requesting user --> FFmpeg["ffmpeg"]
```

- **The service** owns the USB device. It renders the dashboard with Pillow, plays slideshows and video, and saves its state to `/var/lib/deepcool-lm` so it comes back after a reboot. systemd restarts it if anything goes wrong.
- **The app and CLI** never touch USB. They send one JSON request per connection to the service's socket, which identifies the caller with `SO_PEERCRED`.
- **Video** is decoded by `ffmpeg` running as the user who picked the file, never as root, so the service can only play files that user could open anyway.

### Protocol

| | |
| --- | --- |
| USB ID | `3633:0026`, bulk endpoint `0x01` (OUT) |
| Display | 320×240, RGB565 little-endian (153,600 bytes per frame) |
| Frame header | `aa 08 00 00 01 00 58 02 00 2c 01 bc 11` |
| IPC socket | `/var/run/deepcool-lm.sock`, one JSON request per connection |
| IPC actions | `status`, `preview`, `monitor`, `layout`, `image`, `slides`, `slide_options`, `video`, `solid`, `brightness_up`, `brightness_down` |

## Troubleshooting

| Problem | Fix |
| --- | --- |
| **Device not found** | Check the cooler is connected: `lsusb \| grep 3633`. |
| **Temperatures read 0 °C** | Run `sensors`. Intel CPUs may need `sudo modprobe coretemp`. |
| **The app says the service isn't running** | Press *Start Service* in the app, or run `sudo systemctl start deepcool-lm`. |
| **Another tool keeps taking over the screen** | Disable it. The installer disables the old `lm360` and `deepcool-lm-video-loop` services automatically. |
| **A video won't play** | Make sure `ffmpeg` is installed and that you can open the file yourself. |
| **Something else** | Look at `sudo journalctl -u deepcool-lm -f` and [open an issue](https://github.com/AdamElHassanDev/deepcool-lm/issues). |

## Credits

**Built by Adam El-Hassan.**

This project began as a fork of [**deepcool-lm**](https://github.com/daedlock/deepcool-lm) by **dlock**, who reverse-engineered the LM display's USB protocol and wrote the original driver. Thanks also to **Karan Khirsariya** for the cross-platform sensor support and redesigned monitor metrics. Their commits are preserved in this repository's history.

DeepCool is a trademark of its owner. This is an independent community project and is not affiliated with or endorsed by DeepCool.

## License

MIT, following the original project.
