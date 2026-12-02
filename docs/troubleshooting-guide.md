# Nginx Debugging Notes

| Error | Cause | Clue in `/var/log/nginx/error.log` | Fix |
| :--- | :--- | :--- | :--- |
| **502 Bad Gateway** | Upstream app isn't listening | `connect() failed (111: Connection refused) while connecting to upstream` | Start upstream service (e.g. `python3 -m http.server 3000`) |
| **403 Forbidden** | Wrong owner or mode | `directory index of ... is forbidden` / `Permission denied` | `chown -R www-data:www-data`, dirs `755`, files `644` |
| **404 Not Found** | Bad `root` path or missing `index.html` | `open() "/var/www/wrong/index.html" failed (2: No such file)` | Fix `root /var/www/mysite;` |
| **Timed out** | EC2 Security Group blocking 80/443 | `curl` hangs | Open TCP 80 and 443 in Security Group |
| **`[emerg]` config error** | Typo or missing `;` | `sudo nginx -t` prints exact line | Fix config, run `sudo nginx -t`, reload |
