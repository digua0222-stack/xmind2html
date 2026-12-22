@echo off
rem 一键启动 xmind2html：在默认浏览器中打开应用本体（index.html）
rem 用法：双击本文件，或在命令行中执行 start.bat

cd /d "%~dp0"

if not exist index.html (
  echo 错误：未找到 index.html（本脚本应与 index.html 同目录） 1>&2
  pause
  exit /b 1
)

start "" "index.html"

echo 已在默认浏览器中打开 xmind2html，拖入 .xmind 文件即可使用。
