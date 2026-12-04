#!/bin/sh
set -eu

source_dir="$(CDPATH= cd -- "$(dirname -- "$0")/markdown-webview" && pwd)"
cache_dir="${MARKDOWN_WEBVIEW_CACHE_DIR:-${XDG_CACHE_HOME:-$HOME/.cache}/nvim/markdown-webview}"
app_dir="$cache_dir/Markdown Preview.app"
binary="$app_dir/Contents/MacOS/MarkdownPreview"

if [ ! -x "$binary" ] || [ "$source_dir/main.swift" -nt "$binary" ] || [ "$source_dir/Info.plist" -nt "$app_dir/Contents/Info.plist" ]; then
    mkdir -p "$app_dir/Contents/MacOS" "$cache_dir/modules"
    /usr/bin/xcrun swiftc -O -module-cache-path "$cache_dir/modules" \
        "$source_dir/main.swift" -o "$binary"
    cp "$source_dir/Info.plist" "$app_dir/Contents/Info.plist"
fi

if [ "${1:-}" = "--build" ]; then
    printf '%s\n' "$app_dir"
    exit 0
fi

if [ "$#" -ne 1 ]; then
    printf '%s\n' 'Usage: markdown-webview.sh <preview URL> | --build' >&2
    exit 1
fi

exec /usr/bin/open -n -a "$app_dir" --args "$1"
