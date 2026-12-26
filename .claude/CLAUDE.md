# haggarty.dev

Static portfolio site. No build step.

## Layout
- `index.html`, `projects.html`, `warden.html`, `contact.html`, `styles.css` (shared dark theme)
- `CNAME`, `robots.txt`, `Kyle_Haggarty_CV.pdf`
- `.github/workflows/deploy-pages.yml`: publishes `main` to production and `develop` to `/staging`

## Commands
- Preview: `python3 -m http.server 8000`

## Publishing
- A push to `main` or `develop` goes live. Do not push to either without being asked.
- The deploy copies the whole repo except `.git`, `.github` and `.claude`. Anything else added here is served publicly.

Personal overrides go in `CLAUDE.local.md` (gitignored).
