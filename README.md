# Claire的小岛

Claire 的互动式个人作品集，基于 `panggungunvibe/island-portfolio` 的三维小岛模板制作。

## 本地预览

- 双击 `preview.html` 可查看当前内容与版式预览。它是便于快速讨论文案、图片和栏目顺序的轻量交互稿。
- 完整三维版本使用 Vite 与 Three.js。网络可用并安装依赖后，在项目目录运行：

```bash
npm ci
npm run dev
```

## Cloudflare Pages

- Build command: `npm ci && npm run build`
- Build output directory: `dist`

## 内容文件

- `src/portfolio.json`：个人简介、四个站点、作品文案和链接。
- `public/assets/`：网站展示图片。
- `preview.html`：可单独打开的轻量交互预览。

简历已接入：`public/assets/resume.pdf`，在欢迎页可「查看简历」预览或「下载简历」保存。
