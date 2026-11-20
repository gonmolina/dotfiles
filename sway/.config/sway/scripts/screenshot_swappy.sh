#!/bin/sh
set -u

SCREENSHOT_DIR="$HOME/Pictures/Screenshots"
mkdir -p "$SCREENSHOT_DIR"

if [ "${1:-}" = "area" ]; then
    geom="$(slurp)" || exit 0
fi

# Observar guardados solo mientras swappy esté abierto
(
    inotifywait -q -m -e close_write --format '%f' "$SCREENSHOT_DIR" | while IFS= read -r file; do
        case "$file" in
            capture-*.png)
                notify-send -i "$SCREENSHOT_DIR/$file" "Captura guardada" "$file"
                ;;
        esac
    done
) &
watcher_pid=$!

cleanup() {
    sleep 0.2
    pkill -P "$watcher_pid" 2>/dev/null || true
    kill "$watcher_pid" 2>/dev/null || true
}
trap cleanup EXIT INT TERM

if [ "${1:-}" = "area" ]; then
    grim -g "$geom" - | swappy -f -
else
    grim - | swappy -f -
fi
