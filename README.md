# Hello Tailwind + Node (Express)

A tiny hello-world Node.js app that serves an HTML page styled with Tailwind CSS.

## Run locally (Windows PowerShell)

```powershell
npm install
npm run build
npm start
```

Open <http://localhost:3000>

## Dev mode (watch CSS + restart server)

```powershell
npm run dev
```

## Run with Docker

```powershell
docker build -t hello-tailwind-node .
docker run --rm -p 3000:3000 hello-tailwind-node
```

## What’s inside

- `src/server.js` — Express server (serves `public/` + `/api/hello`)
- `src/input.css` — Tailwind entry CSS
- `public/index.html` — simple page
- `public/styles.css` — generated (gitignored)

## Notes

- Tailwind CSS v4 uses the separate PostCSS plugin package `@tailwindcss/postcss` (see `postcss.config.js`).
- Tailwind v4 is CSS-first: `src/input.css` should use `@import "tailwindcss";` so theme tokens (colors/spacing/radius/shadows, etc.) are available. If you use the old `@tailwind base/components/utilities` directives, you can end up with a “mostly unstyled” page because only a tiny subset of utilities gets generated.
- The `Dockerfile` upgrades Alpine OS packages and pins npm via `ARG NPM_VERSION` to help address scanner-reported CVEs in npm-bundled dependencies (e.g., `glob`, `tar`).
