# 🎂 Happy Birthday Mini Website 🎉  

# 🎂 Happy Birthday Mini Website

An interactive mini site built with HTML, CSS, and JavaScript to celebrate someone special.

## Features

- Heartfelt message with typewriter effect
- Responsive layout and animated accents
- Simple to customize

## Local testing

1. Open `index.html` in your browser (double-click or use a local server).

## Deploy to GitHub Pages (quick)

1. Initialize git, create a repo on GitHub, and push to `main` (see `deploy.sh` / `deploy.ps1` helpers).
2. The included GitHub Actions workflow will publish the site to GitHub Pages automatically.

## Notes

- Autoplaying audio may be blocked by browsers until user interaction.
- Customize `greeting` text in `script.js` and styles in `style.css`.

---

Enjoy — feel free to ask me to make visual or content changes.

## Quick Local Test

Start a simple local server from the project folder and open <http://localhost:8000>:

```bash
python -m http.server 8000
```

## One-step publish helper

I added `publish_all.sh` which will:

- commit local changes,
- attempt to create + push a GitHub repo using `gh` (if available),
- optionally upload via SFTP when `SFTP_HOST`, `SFTP_USER`, and `SFTP_REMOTE` are set,
- optionally deploy to Netlify when `NETLIFY_AUTH_TOKEN` and `NETLIFY_SITE_ID` are set.

Usage examples:

```bash
# Commit + create/push GitHub repo (requires gh CLI auth)
./publish_all.sh my-repo-name

#.\sftp_deploy.ps1 -Host example.com -User username -RemotePath /var/www/html/site -PrivateKey C:\path\to\key.pemexport NETLIFY_AUTH_TOKEN=your_token
export NETLIFY_SITE_ID=your_site_id
./deploy_netlify.sh Publish via SFTP (example using env vars)
export SFTP_HOST=example.com
export SFTP_USER=username
export SFTP_REMOTE=/var/www/html/site
export SFTP_PORT=22
export SFTP_KEY=/path/to/key.pem   # optional
./publish_all.sh

# Deploy to Netlify (set NETLIFY_AUTH_TOKEN and NETLIFY_SITE_ID)
export NETLIFY_AUTH_TOKEN=your_token
export NETLIFY_SITE_ID=your_site_id
./publish_all.sh
```

If you prefer, run the individual helpers: `deploy.sh`, `sftp_deploy.ps1`, or `deploy_netlify.sh`.

## Deploy Options

### 1) SFTP / SCP (direct server upload)

- Use `sftp_deploy.ps1` to upload files via `scp`.
- Example (PowerShell):

```powershell
.
\sftp_deploy.ps1 -Host "example.com" -User "username" -RemotePath "/var/www/html/site" -Port 22 -PrivateKey "C:\path\to\key.pem"
```

If you prefer password auth, omit `-PrivateKey` and `scp` will prompt for a password.

### 2) Netlify (recommended for static sites)

- Install Netlify CLI and set environment variables `NETLIFY_AUTH_TOKEN` and `NETLIFY_SITE_ID`.
- Use `deploy_netlify.sh`:

```bash
export NETLIFY_AUTH_TOKEN=your_token_here
export NETLIFY_SITE_ID=your_site_id_here
./deploy_netlify.sh
```

Netlify will serve the site from the repository root using `netlify.toml`.

- **CSS3** (with animations)  
