# Shell Automation

## Server health check script
- Script: `scripts/server-health.sh`
- Reports the hostname and uptime, checks whether Nginx is active, and displays root filesystem and memory usage.
- The script was copied to Ubuntu as `/tmp/server-health.sh`, made executable with `chmod +x`, and run successfully.

## Observed output
- Host: `ubuntu-server`
- Nginx: `active`
- Root filesystem: 42% used, 7.6 GB available
- Available memory: 1.2 GiB

## Run the script on Ubuntu
```bash
chmod +x /tmp/server-health.sh
/tmp/server-health.sh
```
