# 日子有迹 · 2027

A browser-only static website. No build step or server-side runtime is required.

## GitHub Pages

1. Push the contents of this folder to the repository's default branch.
2. In GitHub, open **Settings → Pages**.
3. Under **Build and deployment**, choose **Deploy from a branch**.
4. Select the default branch and `/ (root)`, then save.
5. GitHub Pages will publish the site and show its URL in the Pages settings.

The site stores journal data in the visitor's browser `localStorage`. It does not sync data between devices. Keep regular JSON exports as backups.

## Updating

Replace `index.html` with the new version and push/commit the change to the publishing branch. GitHub Pages will redeploy automatically.

## Privacy

The published website is publicly reachable. Journal entries are stored locally in each browser and are not included in this repository unless someone explicitly exports and commits them. Never commit exported personal backups, credentials, API keys, or private data.

## Exporting records

Use **导出备份** to save a complete JSON backup, or **导出 Word** to create a `.docx` archive containing plans, check-ins, books/films/series, and life notes. Both exports are generated locally in the browser.
