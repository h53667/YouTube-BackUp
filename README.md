# 📺 BackUpYT
# THIS IS 100% AI-CREATED (i only tested and made SOME parts of a code)
#AI-CREATED

## WHEN CHANGING LOOK CLOSER TO THAT YOU PUT TO channels.txt

![WARNING](https://raw.githubusercontent.com/h53667/YouTube-BackUp/refs/heads/main/INFO.png)

A lightweight yet powerful YouTube media server and downloader for **OpenWrt**-based routers.

This project allows you to remotely download YouTube videos directly to your router (bypassing restrictions and 403 errors), automatically fetch metadata (author, views, upload date), generate a beautiful web gallery, and stream content to TVs and devices.

[![GitHub Release](https://img.shields.io/github/release/h53667/YouTube-BackUp/)](https://github.com/h53667/YouTube-BackUp//releases)
[![Github All Releases](https://img.shields.io/github/downloads/h53667/YouTube-BackUp//total.svg)](https://github.com/h53667/YouTube-BackUp//releases)
[![Github Latest Release](https://img.shields.io/github/downloads/h53667/YouTube-BackUp/latest/total.svg)](https://github.com/h53667/YouTube-BackUp//releases)
[![ViewCount](https://views.whatilearened.today/views/github/remittor/zapret-openwrt.svg)](https://github.com/remittor/zapret-openwrt)

## ✨ Key Features

- **Bypass 403 Errors:** Uses up-to-date `player_client` arguments (`web,android,tv`) and correct `yt-dlp` parameters for stable downloads.
- **Automatic Metadata:** The script parses the `.info.json` downloaded alongside the video to display the real author, upload date, and view count.
- **User-Friendly Web UI:** A modern interface with dark/light themes, a built-in video player, and a live download log.
- **Streaming Optimization:** Utilizes the `+faststart` flag for quick playback start and correct seeking.
- **Channel Monitoring:** A built-in `check.sh` script to monitor new videos on specific YouTube channels.
- **Manual Upload:** Ability to upload your own video files via the web interface.

## 🏗 Architecture

- **`index.html`** — Web interface (Frontend).
- **`api.sh`** — CGI script (Backend) that manages downloads, serves the JSON list of videos, and handles metadata.
- **`check.sh`** — Script for finding new videos on specified channels.
- **`uhttpd`** — OpenWrt web server (handles the UI and downloads).

## 🚀 Installation & Setup

### Prerequisites
Make sure the following packages are installed on your router:
```bash
luci-app-uhttpd (FOR WEB-INTERFACE)
block-mount (TO USE USB)
kmod-usb2 (FOR USB ver. 2.x)
kmod-usb3 (FOR USB ver. 3.x)
!!OPTIONAL!!luci-app-samba4 (OPTIONAL!! for easier setup)
!!OPTIONAL!!luci-app-zapret (if YouTube not aviable in your region)
!!OPTIONAL!!sing-box OR sing-box-tiny (if YouTube not aviable in your region)
```

## Conf a USB flash
Set Filesystem to "exfat"
Place "yt-site" Folder into Your USB 
Then Plug It Out From PC and to Your Router
Go to /luci/admin/system/mounts

# Im too Lazy to Write It Down, Just Follow These:
## 1
![Setup0](https://github.com/h53667/YouTube-BackUp/blob/main/Setup/setup1.png) 
## 2
![Setup1](https://github.com/h53667/YouTube-BackUp/blob/main/Setup/setup2.png)
## 3
![Setup2](https://github.com/h53667/YouTube-BackUp/blob/main/Setup/setup3.png)
## 4
![Setup3](https://github.com/h53667/YouTube-BackUp/blob/main/Setup/setup4.png)
## 5
![Setup4](https://github.com/h53667/YouTube-BackUp/blob/main/Setup/setup5.png)
## 6
![Setup5](https://github.com/h53667/YouTube-BackUp/blob/main/Setup/setup6.png)
## 7
![Setup6](https://github.com/h53667/YouTube-BackUp/blob/main/Setup/setup7.png)
## 8
![Setup7](https://github.com/h53667/YouTube-BackUp/blob/main/Setup/setup8.png)
## 9
![Setup8](https://github.com/h53667/YouTube-BackUp/blob/main/Setup/setup9.png)
## 10
![Setup9](https://github.com/h53667/YouTube-BackUp/blob/main/Setup/setup10.png)
