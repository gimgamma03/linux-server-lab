#!/usr/bin/env bash

set -u

printf 'Linux Server Lab health check\n'
printf 'Host: %s\n' "$(hostname)"
printf 'Uptime: %s\n' "$(uptime -p)"

if systemctl is-active --quiet nginx; then
  printf 'Nginx: active\n'
else
  printf 'Nginx: inactive\n'
fi

printf '\nDisk usage for /:\n'
df -h /

printf '\nMemory usage:\n'
free -h
