# Nginx Web Server

## Environment and access path
- Ubuntu Server runs in Oracle VirtualBox with NAT networking.
- Nginx listens on guest TCP port 80.
- UFW allows the `Nginx HTTP` profile.
- VirtualBox forwards host `127.0.0.1:8080` to guest port `80`.
- The page was verified in a Windows browser at `http://127.0.0.1:8080`.

## Installation and service check
```bash
sudo apt update
sudo apt install nginx
systemctl is-active nginx
```

The service check returned `active`.

## Web content
- Portfolio page source: `nginx/index.html`
- Deployed path: `/var/www/html/index.html`
- The source file was copied from Windows to `/tmp/lab-index.html` with `scp`, then installed into the Nginx web root with:

```bash
sudo install -o root -g root -m 644 /tmp/lab-index.html /var/www/html/index.html
```

## Network and firewall rules
- UFW rule: `sudo ufw allow 'Nginx HTTP'`
- VirtualBox NAT rule: TCP host `127.0.0.1:8080` to guest port `80`
- Browser verification showed the custom Linux Server Lab page served by Nginx.
