# Logs and Basic Troubleshooting

## Nginx service journal
- `sudo journalctl -u nginx -n 20 --no-pager` showed the service start entries, including `Started nginx.service`.
- This confirmed the service startup was recorded by systemd.

## Nginx access log
- `sudo tail -n 10 /var/log/nginx/access.log` showed browser requests.
- `GET /` returned HTTP `200`, confirming the page request succeeded.
- The browser also requested `/favicon.ico` and received `404` because no favicon was provided. The main page still loaded successfully.

## Nginx error log
- `sudo tail -n 10 /var/log/nginx/error.log` showed a `notice` about inherited sockets during startup.
- No service failure was indicated by this message.

## Commands used
```bash
sudo journalctl -u nginx -n 20 --no-pager
sudo tail -n 10 /var/log/nginx/access.log
sudo tail -n 10 /var/log/nginx/error.log
```
