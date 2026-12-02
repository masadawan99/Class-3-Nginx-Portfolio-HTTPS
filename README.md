# Class 3 — Nginx Static Portfolio & HTTPS

Static portfolio website served with Nginx, featuring gzip compression, 30-day static asset caching, error debugging notes, and Let's Encrypt Certbot HTTPS automation.

## What's inside

- `site/` — responsive HTML/CSS/JS portfolio with a `localStorage` dark mode toggle
- `docker-compose.yml` + `nginx/docker-local.conf` — local Nginx preview on port `8083`
- `nginx/mysite.conf` — EC2 Nginx server block (`gzip`, 30-day static asset caching, security headers)
- `scripts/deploy-ec2.sh` — deploys to `/var/www/mysite` as `www-data` (`755` directories / `644` files)
- `docs/troubleshooting-guide.md` — quick reference for `502`, `403`, `404`, and `[emerg]` syntax errors
- `scripts/enable-https-certbot.sh` + `docs/tls-notes.md` — Certbot HTTPS setup and dry-run renewal

## Local Docker preview

```bash
docker compose up -d
# open http://localhost:8083
curl -I http://localhost:8083/css/style.css
docker compose down
```

## EC2 deployment & HTTPS

```bash
bash scripts/deploy-ec2.sh
bash scripts/enable-https-certbot.sh <your-domain>
```

The deploy script sets `www-data:www-data` ownership with `755` directories and `644` files instead of `chmod 777`, then runs `nginx -t` before reloading. See [docs/troubleshooting-guide.md](docs/troubleshooting-guide.md) for common Nginx failure diagnostics.

## UI previews

![Portfolio Light Mode](screenshots/portfolio_light.png)

![Portfolio Dark Mode](screenshots/portfolio_dark.png)

## Author

Muhammad Asad
