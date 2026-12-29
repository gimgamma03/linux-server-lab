# Backup and Monitoring

## Nginx backup
- Created `/tmp/nginx-lab-backup.tar.gz` from `/etc/nginx` and `/var/www/html`.
- Listed the archive contents with `tar -tzf` and confirmed it included the Nginx configuration and deployed `index.html`.
- `tar` reported that leading `/` characters were removed from stored paths. This is expected; archive paths are stored relative to the filesystem root.

```bash
sudo tar -czf /tmp/nginx-lab-backup.tar.gz /etc/nginx /var/www/html
tar -tzf /tmp/nginx-lab-backup.tar.gz
```

## Basic monitoring
- Re-ran the health check script every five seconds with `watch -n 5 /tmp/server-health.sh`.
- The output showed Nginx active, root disk usage at 42%, and 1.2 GiB of available memory.
- Press `Ctrl+C` to stop the repeated check.
