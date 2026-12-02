# Let's Encrypt & TLS Handshake Notes

1. **Client Hello** - Browser sends supported TLS versions and cipher suites.
2. **Certificate** - Server returns the Let's Encrypt certificate chain.
3. **Key Exchange** - Both sides derive the session key.
4. **Encrypted HTTP** - Traffic moves over port 443; port 80 returns `301 Moved Permanently` to `https://`.

Always test renewal after initial setup:
```bash
sudo certbot renew --dry-run
```
