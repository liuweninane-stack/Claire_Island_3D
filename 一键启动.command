#!/bin/zsh
cd "$(dirname "$0")"
clear
printf 'Claire 的 3D 小岛作品集\n\n'
if ! command -v node >/dev/null 2>&1 || ! command -v npm >/dev/null 2>&1; then
  printf '这台电脑还没有检测到 Node.js 和 npm。\n请先安装 Node.js 20 或更高版本（安装包内说明文件有链接），安装后重新双击本文件。\n\n'
  read -k 1 '?按任意键关闭窗口。'
  exit 1
fi
node -e 'const [a,b]=process.versions.node.split(".").map(Number); if(a<20 || (a===20 && b<19)){console.error("需要 Node.js 20.19 或更高版本"); process.exit(1)}' || { read -k 1 '?请升级 Node.js 后重试。按任意键关闭。'; exit 1; }
if [[ ! -d node_modules ]]; then
  printf '首次启动，需要下载项目依赖，请保持联网。\n'
  npm ci || { printf '\n依赖安装失败，请检查网络后重试。\n'; read -k 1 '?按任意键关闭窗口。'; exit 1; }
fi
printf '\n正在启动网站，浏览器即将打开。关闭此终端窗口会停止网站。\n'
(sleep 2; open http://127.0.0.1:5173) &
npm run dev
