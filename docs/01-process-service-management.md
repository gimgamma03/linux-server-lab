# Process and Service Management

## Environment
- Ubuntu Server in Oracle VirtualBox
- SSH access through Windows host port 2222 to guest port 22

## Process inspection
- `ps` showed processes associated with the current shell.
- `ps aux | head` showed the first rows of the system-wide process list.
- `sleep 300 &` started a temporary background process.
- `jobs` showed the background job as running.
- `ps -p $! -o pid,stat,cmd` displayed its PID, state, and command. The first attempt used the misspelled format field `smd`; changing it to `cmd` worked.
- `kill $!` stopped the temporary process, and `jobs` then showed it as terminated.

## Service inspection and control
- `systemctl status ssh --no-pager` showed `ssh.service` as active (running) and enabled.
- `systemctl status cron --no-pager` showed `cron.service` as active (running) and enabled.
- `sudo systemctl restart cron` completed without printed output.
- `systemctl is-active cron` returned `active` after the restart.

## Notes
- `active` describes whether a service is running now.
- `enabled` describes whether it is configured to start during boot.
- No persistent service configuration was changed in this exercise.
