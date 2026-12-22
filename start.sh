#!/usr/bin/env bash
# 一键启动 xmind2html：在默认浏览器中打开应用本体（index.html）
# 用法：./start.sh        （macOS 可双击本文件，或在终端中执行）
set -e

cd "$(dirname "$0")"

if [ ! -f index.html ]; then
  echo "错误：未找到 index.html（本脚本应与 index.html 同目录）" >&2
  exit 1
fi

case "$(uname -s)" in
  Darwin*) open "index.html" ;;                                  # macOS
  *)                                                               # Linux 及其他
    if command -v xdg-open >/dev/null 2>&1; then
      xdg-open "index.html"
    else
      echo "无法自动调起浏览器，请手动用浏览器打开本目录下的 index.html" >&2
      exit 1
    fi
    ;;
esac

echo "已在默认浏览器中打开 xmind2html，拖入 .xmind 文件即可使用。"
