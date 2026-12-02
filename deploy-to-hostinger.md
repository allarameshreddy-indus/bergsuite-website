# Deploy Bergsuite to Hostinger

Static Vite + React site. Repo: https://github.com/allarameshreddy-indus/bergsuite-website

## Build

```bash
npm install
npm run build
```

Output is in `dist/` (`index.html`, `assets/`, `.htaccess` for SPA rewrites).

## Upload to Hostinger

1. Log in to Hostinger → **Websites** → open your site → **File Manager**.
2. Open `public_html/` (document root).
3. Optional: download or rename the current contents as a backup.
4. Delete the old site files inside `public_html/` (leave the folder itself).
5. Upload the **contents** of `dist/` into `public_html/` — not the `dist` folder itself. You should end up with:
   - `public_html/index.html`
   - `public_html/.htaccess`
   - `public_html/assets/`
6. Keep the existing SPA `.htaccess` from the build (rewrites non-file routes to `/index.html`).

## SSL

In Hostinger, enable the free SSL certificate for your domain (SSL / Security). Wait for it to become active, then open `https://your-domain` and check a few routes (e.g. `/about`, `/contact`) so client-side routing works.

## Update later

1. Pull latest `main`, run `npm run build`.
2. Replace `public_html/` contents with the new `dist/` contents (keep `.htaccess`).
