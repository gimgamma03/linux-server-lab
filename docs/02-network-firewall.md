# Network and Firewall Basics

## Environment
- Ubuntu Server in Oracle VirtualBox using NAT
- VirtualBox SSH port forwarding: Windows `2222` to Ubuntu `22`

## Network checks
- `ip -br addr` showed interface `enp0s3` up with IPv4 address `10.0.2.15`.
- `ip route` showed default gateway `10.0.2.2` through `enp0s3`.
- `ping -c 4 1.1.1.1` received 4 of 4 replies with 0% packet loss.
- `getent hosts ubuntu.com` returned IPv6 addresses, confirming name resolution.

## UFW firewall
- Initial `sudo ufw status verbose` result: `Status: inactive`.
- `sudo ufw allow OpenSSH` added the SSH application rule for IPv4 and IPv6.
- `sudo ufw show added` confirmed the rule before enabling the firewall.
- `sudo ufw enable` activated UFW and enabled it at startup.
- Final `sudo ufw status verbose` showed:
  - Status: active
  - Default incoming policy: deny
  - Default outgoing policy: allow
  - `22/tcp (OpenSSH)` allowed from anywhere for IPv4 and IPv6
- A new SSH connection from Windows using `ssh -p 2222 minwoo@127.0.0.1` succeeded after enabling UFW.

## Notes
- The VirtualBox host port `2222` forwards to the guest's SSH port `22`.
- UFW allows SSH on the Ubuntu guest; VirtualBox NAT forwarding is a separate network setting.
