#!/bin/sh
export PATH=/usr/sbin:/usr/bin:/sbin:/bin
VIDEO_DIR="/mnt/sda1/yt-site/video"
OUT_FILE="/mnt/sda1/yt-site/new_links.txt"
CHANNELS_FILE="/mnt/sda1/yt-site/channels.txt"

HOST="youtube"".com"
PREFIX="https://www.$HOST"

# Проверяем, существует ли файл со списком каналов
if [ ! -f "$CHANNELS_FILE" ]; then
  echo "Error: File $CHANNELS_FILE Not Found!" >> "$OUT_FILE"
  exit 1
fi

> "$OUT_FILE"

# Читаем файл построчно
while IFS= read -r NAME || [ -n "$NAME" ]; do
  # Удаляем пробелы в начале и конце строки
  NAME=$(echo "$NAME" | sed 's/^[[:space:]]*//;s/[[:space:]]*$//')
  
  # Пропускаем пустые строки и строки с комментариями (начинающиеся с #)
  [ -z "$NAME" ] && continue
  case "$NAME" in \#*) continue ;; esac

  URL="$PREFIX/@$NAME/videos"
  IDS=$(curl -skL --max-time 8 -A "Mozilla/5.0" "$URL" | grep -o '"videoId":"[a-zA-Z0-9_-]\{11\}"' | cut -d'"' -f4 | awk '!seen[$0]++' | head -n 5)

  for ID in $IDS; do
    if ! ls "$VIDEO_DIR"/*"$ID"* >/dev/null 2>&1; then
      echo "$PREFIX/watch?v=$ID  (@$NAME)" >> "$OUT_FILE"
    fi
  done
done < "$CHANNELS_FILE"