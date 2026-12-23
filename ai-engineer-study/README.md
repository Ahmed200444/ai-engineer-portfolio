# AI Engineer Study

A self-contained, in-browser study platform for becoming an AI engineer: 11 phases, 149 lessons, 149 quizzes and 218 exercise routes, plus 6 portfolio projects, 10 local projects and a real-model lab. It is a single static file with no build step and no backend.

**Live site:** https://ahmed-ai-engineer-study.netlify.app/

## Run it
- Open `index.html` in a browser, or serve this folder with any static server (`python -m http.server`).
- Python exercises run in the browser with Pyodide (loaded from the jsDelivr CDN), so they need an internet connection the first time.
- Deploy by uploading this folder to any static host (it is deployed to Netlify).

## Your progress
All progress is stored in your browser under one `localStorage` key, `ai-study-phase0-v1`. Use the in-app Backup page to export it before moving to a different address (opening the file directly and opening it from a web address use separate storage).

## Version 27.5 (hardening of v27.4)
- GitHub links in published items are validated (`https://github.com/...` only), on render and when a backup is restored.
- Restoring a backup ignores `__proto__` / `constructor` / `prototype` keys.
- Unknown `#/routes` show a "not found" notice instead of silently showing the home page. All 584 routes still render.
- Skip link no longer changes the route; two open tabs no longer overwrite each other's saves; inline SVG favicon.
- A conservative CSP meta tag (`object-src 'none'; base-uri 'self'; form-action 'none'`). A stricter policy was tested but not shipped, because the publish bridge on claude.ai could not be tested under it.

## Review fixes on top of 27.5
- Docker lesson and exercise: the project is installed after its code is copied, so the image builds.
- Page addresses such as `#/toString` show the "not found" notice instead of a script error.
- A restored backup can no longer put non-numbers or unsafe text where numbers and notes are shown.
- Quiz answers appear in mixed order, and Backup says when you last saved one and reminds you.
- When another tab saves, code and notes you had typed are kept so you can copy them back.

## Notes
- `GH_OWNER` and a Claude Code Remote trigger id are set near the top of the script for the "Publish to GitHub" feature. They are identifiers, not credentials.
