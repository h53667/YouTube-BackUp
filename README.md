# 📺 BackUpYTDLNA
# THIS IS 100% AI-CREATED (i only tested and made SOME parts of a code)
#AI-CREATED

![WARNING]([https://img.shields.io/github/license/your-username/your-repo-name?style=flat-square&color=green](https://raw.githubusercontent.com/h53667/YouTube-BackUp/refs/heads/main/INFO.png))

A lightweight yet powerful YouTube media server and downloader for **OpenWrt**-based routers.

This project allows you to remotely download YouTube videos directly to your router (bypassing restrictions and 403 errors), automatically fetch metadata (author, views, upload date), generate a beautiful web gallery, and stream content to TVs and devices via DLNA (MiniDLNA).

![GitHub last commit](https://img.shields.io/github/last-commit/your-username/your-repo-name?style=flat-square&color=blue)
![GitHub license](https://img.shields.io/github/license/your-username/your-repo-name?style=flat-square&color=green)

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
opkg update
opkg install yt-dlp ffmpeg curl minidlna uhttpd
