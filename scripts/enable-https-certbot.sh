#!/usr/bin/env bash
# Enable Let's Encrypt HTTPS with Certbot and verify renewal
# Example domain with Elastic IP: 13-233-45-67.sslip.io
set -euo pipefail

DOMAIN="${1:?Usage: bash enable-https-certbot.sh <your-domain>}"

sudo apt-get update -y
sudo apt-get install -y certbot python3-certbot-nginx
sudo certbot --nginx -d "$DOMAIN" --redirect --non-interactive --agree-tos -m "admin@${DOMAIN}"
sudo certbot renew --dry-run
curl -I "http://${DOMAIN}"
curl -vI "https://${DOMAIN}"
