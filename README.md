# DeepCool LM for Linux

A Linux service, CLI and desktop app for **Deepcool LM series AIO coolers** with a 320×240 display. Show live system stats on a layout you design yourself, a photo or slideshow, a trimmed video loop or a solid colour, and switch between them from a desktop app.

![DeepCool LM desktop app](docs/app-stats.png)

> Tested on the **LM360**. Other LM models with USB ID `3633:0026` (LM240, LM280, …) should work but are untested. Reports are welcome!

## Features

- **Custom stats dashboard.** Drag widgets around a live preview and drag their corners to resize them. Widgets include CPU and GPU load, memory, VRAM, power, CPU/GPU temperature and a clock, each shown as a glowing ring gauge or a card. Changes go to the cooler instantly.
- **Classic layout.** The Windows-style DeepCool temperature screen is still one click away.
- **Images and slideshows.** Pick one picture or many, set the seconds per image and crossfade between them. Choose *Fill* to crop or *Fit* to letterbox.
- **Video loops.** Choose any clip, then drag the yellow handles on the filmstrip to trim it to the exact part you want looped. Short loops play seamlessly from memory.
- **Solid colour.** Black makes a tidy "screen off".
- **Live mirror.** The app shows exactly what the cooler is displaying right now.
- **Remembers everything.** The service restores your last mode, layout and images after a reboot.
- **Hardware support.** AMD and Intel CPUs, plus AMD (sysfs) and NVIDIA (NVML / nvidia-smi) GPUs.

| Images & slideshows | Trimmed video loops |
| --- | --- |
| ![Images](docs/app-images.png) | ![Video](docs/app-video.png) |

## Installation

```bash
git clone https://github.com/AdamElHassanDev/deepcool-lm.git
cd deepcool-lm
sudo ./install.sh        # or: sudo ./install.sh -y  to accept the defaults
```

This installs the background service (`deepcool-lm.service`), the `deepcool-lm` CLI and the **DeepCool LM** app in your application menu.

### Dependencies

```bash
# Fedora
sudo dnf install lm_sensors python3-pyusb python3-psutil python3-pillow \
                 python3-gobject gtk4 libadwaita ffmpeg

# Arch Linux
sudo pacman -S lm_sensors python-pyusb python-psutil python-pillow \
               python-gobject python-cairo gtk4 libadwaita ffmpeg

# Ubuntu / Debian (libadwaita 1.7+ required for the app)
sudo apt install lm-sensors python3-usb python3-psutil python3-pil \
                 python3-gi python3-gi-cairo gir1.2-adw-1 ffmpeg
```

Optional extras:
- **Montserrat font:** used for the dashboard's numerals; falls back to DejaVu Sans.
- **`nvidia-ml-py`:** cheaper NVIDIA readings.

To set up the temperature sensors:

```bash
sudo sensors-detect     # answer YES to save the configuration
sudo systemctl enable --now lm_sensors
```

## Using the app

Open **DeepCool LM** from your app menu (or run `deepcool-lm-gui`). The app runs as your normal user and talks to the root service over a local socket.

- **Stats:** edit the dashboard.
  - *Add Widget* adds a new widget.
  - Drag a widget to move it, or drag a corner to resize it.
  - Arrow keys nudge the selected widget; Delete removes it.
  - The *Power Estimate* settings add an allowance for the rest of the PC.
- **Images:** add pictures, set the timing, then press *Show on Cooler*.
- **Video:** choose a clip, trim it with the handles, then press *Play on Cooler*.
- **Color:** click a swatch, or pick a custom colour.
- **Drag and drop:** drop an image or video file anywhere on the window.

> **About power readings:** Linux can measure CPU package power (RAPL) and GPU board power, but nothing measures the whole PC. Without a smart PSU, the dashboard shows CPU + GPU, plus an optional allowance you set for drives, fans and the motherboard.

## CLI

The CLI talks to the running service, so these commands never fight over the display:

```bash
deepcool-lm monitor                      # switch back to the stats dashboard
deepcool-lm image ~/Pictures/photo.jpg   # show an image
deepcool-lm solid --color 0 0 0          # solid colour
deepcool-lm brightness up                # or: down
```

Running `sudo deepcool-lm monitor --layout classic` *without* the service starts it in the foreground. A layout saved from the app takes precedence over `--layout`.

## Service

```bash
sudo systemctl status deepcool-lm
sudo journalctl -u deepcool-lm -f
sudo systemctl restart deepcool-lm
```

Saved state lives in `/var/lib/deepcool-lm`. Videos are decoded by `ffmpeg` running as the user who chose the video, never as root.

## Uninstall

```bash
sudo ./uninstall.sh
```

## Technical details

| | |
| --- | --- |
| USB ID | `3633:0026`, bulk endpoint `0x01` (OUT) |
| Display | 320×240, RGB565 little-endian (153,600 bytes per frame) |
| Frame header | `aa 08 00 00 01 00 58 02 00 2c 01 bc 11` |
| IPC socket | `/var/run/deepcool-lm.sock`, one JSON request per connection |
| IPC actions | `status`, `preview`, `monitor`, `layout`, `image`, `slides`, `slide_options`, `video`, `solid`, `brightness_up`, `brightness_down` |

### Troubleshooting

- **Device not found:** run `lsusb | grep 3633`.
- **Temperatures read 0 °C:** run `sensors`. Intel CPUs may need `sudo modprobe coretemp`.
- **The app says the service isn't running:** press *Start Service* in the app, or run `sudo systemctl start deepcool-lm`.
- **Another tool keeps taking over the screen:** disable it. The installer disables the old `lm360` and `deepcool-lm-video-loop` services automatically.

## Credits

**Built by Adam El-Hassan.**

This project began as a fork of [**deepcool-lm**](https://github.com/daedlock/deepcool-lm) by **dlock**, who reverse-engineered the LM display's USB protocol and wrote the original driver. Thanks also to **Karan Khirsariya** for the cross-platform sensor support and redesigned monitor metrics. Their commits are preserved in this repository's history.

## License

MIT, following the original project.
