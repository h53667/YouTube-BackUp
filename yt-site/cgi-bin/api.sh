#!/bin/sh
export PATH=/usr/sbin:/usr/bin:/sbin:/bin
VIDEO_DIR="/mnt/sda1/yt-site/video"
CACHE_DIR="/mnt/sda1/yt-site/cache/download"
OUT_FILE="/mnt/sda1/yt-site/new_links.txt"
DL_LOG="/mnt/sda1/yt-site/yt_dl.log"

# 1. Запуск проверки каналов
if [ "$QUERY_STRING" = "check=1" ]; then
  echo "Content-Type: text/plain; charset=utf-8"
  echo ""
  sh /mnt/sda1/yt-site/check.sh >/mnt/sda1/yt-site/yt_check.log 2>&1 &
  echo "started"
  exit 0
fi

# 2. Выдача списка новых ссылок
if [ "$QUERY_STRING" = "links=1" ]; then
  echo "Content-Type: text/plain; charset=utf-8"
  echo ""
  [ -f "$OUT_FILE" ] && cat "$OUT_FILE" || echo ""
  exit 0
fi

# 3. Выдача живого лога скачивания
if [ "$QUERY_STRING" = "dllog=1" ]; then
  echo "Content-Type: text/plain; charset=utf-8"
  echo ""
  [ -f "$DL_LOG" ] && tail -n 40 "$DL_LOG" || echo "Лог пока пуст..."
  exit 0
fi

# 4. Скачивание видео с YouTube по ID (GET ?dl=ID)
case "$QUERY_STRING" in
  dl=*)
    VID=$(echo "$QUERY_STRING" | cut -d'=' -f2 | tr -cd 'a-zA-Z0-9_-')
    echo "Content-Type: text/plain; charset=utf-8"
    echo ""
    if [ -z "$VID" ]; then
      echo "Ошибка: неверный ID видео"
      exit 0
    fi
    mkdir -p "$CACHE_DIR" "$VIDEO_DIR"
    echo "=== Старт загрузки ID: $VID ($(date '+%H:%M:%S')) ===" > "$DL_LOG"
    (
      HOST="youtube"".com"
      URL="https://www.$HOST/watch?v=$VID"
      yt-dlp \
        --newline \
        --cache-dir "/mnt/sda1/yt-site/cache" \
        --js-runtimes none \
        --extractor-args "youtube:player_client=web,android,tv" \
		--postprocessor-args "ffmpeg:-movflags +faststart" \
        --write-info-json \
        -f "best[height<=720]/best" \
        --no-playlist \
        -o "$CACHE_DIR/%(title)s [%(id)s].%(ext)s" \
        "$URL" >> "$DL_LOG" 2>&1
      mv "$CACHE_DIR"/* "$VIDEO_DIR"/ 2>/dev/null
      /etc/init.d/minidlna restart >/dev/null 2>&1
      echo "=== Готово! Файл перенесён в /video ($(date '+%H:%M:%S')) ===" >> "$DL_LOG"
    ) &
    echo "started"
    exit 0
    ;;
esac

# 5. Ручная загрузка файла с ПК/телефона
if [ "$REQUEST_METHOD" = "POST" ]; then
  FNAME=$(echo "$HTTP_X_FILE_NAME" | sed 's/[^a-zA-Z0-9._-]/_/g')
  [ -z "$FNAME" ] && FNAME="video_$(date +%s).mp4"
  cat > "$VIDEO_DIR/$FNAME"
  /etc/init.d/minidlna restart >/dev/null 2>&1 &
  echo "Content-Type: text/plain; charset=utf-8"
  echo ""
  echo "OK: $FNAME"
  exit 0
fi

# 6. Основной JSON для главной страницы
echo "Content-Type: application/json; charset=utf-8"
echo ""

MODEL=$(cat /tmp/sysinfo/model 2>/dev/null || echo "Beeline SmartBox GIGA")
OS=$(. /etc/openwrt_release; echo "$DISTRIB_DESCRIPTION")
MEM=$(free | awk '/Mem:/ {printf "%d/%d МБ", $3/1024, $2/1024}')

chk() {
  CODE=$(curl -sk -o /dev/null -w "%{http_code}" --max-time 3 "$1" 2>/dev/null)
  [ "$CODE" != "000" ] && [ -n "$CODE" ] && echo "true" || echo "false"
}

W=$(chk "https://youtube.com")
G=$(chk "https://googlevideo.com")
A=$(chk "https://googleapis.com")
I=$(chk "https://i.ytimg.com")

printf '{"router":"%s • %s • RAM: %s","checks":{"web":%s,"gvideo":%s,"api":%s,"img":%s},"videos":[' "$MODEL" "$OS" "$MEM" "$W" "$G" "$A" "$I"

FIRST=1
for f in "$VIDEO_DIR"/*.mp4 "$VIDEO_DIR"/*.mkv "$VIDEO_DIR"/*.webm; do
  [ -e "$f" ] || continue
  
  NAME=$(basename "$f" | sed 's/"/\\"/g')
  SIZE=$(du -h "$f" | cut -f1)
  
  DATE=$(date -r "$f" "+%d.%m.%Y" 2>/dev/null || echo "недавно")
  AUTHOR="Неизвестно"
  VIEWS="0"
  
  META="${f%.*}.info.json"
  if [ -f "$META" ]; then
    # Дата
    U_DATE=$(grep -o '"upload_date": *"[0-9]\{8\}"' "$META" | head -n 1 | cut -d'"' -f4)
    if [ -n "$U_DATE" ]; then
      DATE=$(echo "$U_DATE" | awk '{print substr($0,7,2)"."substr($0,5,2)"."substr($0,1,4)}')
    fi
    
    # Автор (ищем uploader, если нет - channel_id)
    AUTHOR_RAW=$(grep -o '"uploader": *"[^"]*"' "$META" | head -n 1 | cut -d'"' -f4)
    if [ -z "$AUTHOR_RAW" ]; then
      AUTHOR_RAW=$(grep -o '"channel_id": *"[^"]*"' "$META" | head -n 1 | cut -d'"' -f4)
    fi
    [ -n "$AUTHOR_RAW" ] && AUTHOR=$(echo "$AUTHOR_RAW" | sed 's/"/\\"/g')
    
    # Просмотры
    VIEWS_RAW=$(grep -o '"view_count": *[0-9]*' "$META" | head -n 1 | sed 's/[^0-9]*//g')
    [ -n "$VIEWS_RAW" ] && VIEWS="$VIEWS_RAW"
  fi

  [ $FIRST -eq 0 ] && printf ','
  FIRST=0
  printf '{"file":"%s","size":"%s","date":"%s","author":"%s","views":"%s"}' "$NAME" "$SIZE" "$DATE" "$AUTHOR" "$VIEWS"
done
printf ']}'
