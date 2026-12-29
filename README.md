# Salarvand System Management Tools

An all-in-one interactive launcher for server administration tools.

## Quick install

```bash
sudo bash -c "$(curl -fsSL https://raw.githubusercontent.com/Salarvand-Education/AS-All/main/Menu.sh)"
```

## Available tools

| # | Tool | What it does |
|---|------|--------------|
| 1 | [UFW Manager](https://github.com/Salarvand-Education/Auto-ufw) | Firewall management that allows your SSH port before UFW is enabled or reset. |
| 2 | [Hetzner Abuse](https://github.com/Salarvand-Education/Hetzner-Abuse) | Blocks outgoing traffic to reported IP ranges, with automatic updates, exceptions, disable and uninstall. |
| 3 | [Config VPS for Direct](https://github.com/Salarvand-Education/Direct) | Installs nginx and deploys a random website template as a decoy site. |
| 4 | [Automated Reboot](https://github.com/Salarvand-Education/Areboot) | Schedules reboots with cron, with a cleanup before each one. Also has a full maintenance option (update and cleanup; it closes non-SSH connections). |
| 5 | [HAProxy Setup](https://github.com/Salarvand-Education/Haproxy) | Installs HAProxy and manages IPv4/IPv6 forwarding rules. |
| 6 | [Unbound DNS](https://github.com/Salarvand-Education/Unbound) | Installs, configures or removes a local DNS resolver. |
| 7 | [Server Defender](https://github.com/Salarvand-Education/Server-Defender) | Optional SSH port change (off by default, old port stays open), Hetzner Abuse protection (on by default) and optional UFW manager. |
| 8 | [AS-BBR Network Optimizer](https://github.com/Salarvand-Education/AS-BBR) | TCP BBR and buffer tuning, DNS fix, MTU finder, and restore of original settings. |
| 9 | [Enable Root SSH](https://github.com/Salarvand-Education/Enable-Root) | Enables root login with an SSH key (default) or a password (asks for confirmation). |
| 10 | [Fail2Ban Setup](https://github.com/Salarvand-Education/Fail2ban) | Installs or removes Fail2Ban, sets ban time and retries, shows status. |
| 11 | [Port Forwarder](https://github.com/Salarvand-Education/Port-forwarder) | Forwards TCP/UDP ports and port ranges with Xray, with config backups. |
| 12 | [AS-Tunnel](https://github.com/Salarvand-Education/AS-Tunnel) | Creates and manages Traefik TCP tunnels over IPv4/IPv6. |
| 13 | [6to4 Tunnel](https://github.com/Salarvand-Education/6to4) | Sets up 6to4 and related IPv6 tunnels (GRE6, IP6IP6, optional IPsec). |

## Launcher safety

The launcher downloads each selected script to a temporary file, checks that
the download is non-empty, runs `bash -n` before execution, and reports the
real download/execution exit code. A failed `curl` no longer looks like a
successful empty `bash -c` invocation.

## Requirements

- Root access
- Debian/Ubuntu-based system (the tools use `apt`; some have partial support for other distributions)
- Internet access to download the selected tool

## Important recovery note

For Hetzner Abuse, use **Disable blocking / restore access** or:

```bash
curl -fsSLO https://raw.githubusercontent.com/Salarvand-Education/Hetzner-Abuse/main/Abuse.sh
sudo bash Abuse.sh --disable --yes
```

For Server Defender, keep the old SSH port until the new port has been tested
in a second terminal. If needed, restore the backup from
`/tmp/server-defender-backup.*` through the provider console.

## Contributing

Please include the exact command, distribution/version, and visible error
output when opening an issue. For APT failures, attach
`/var/log/salarvand-apt-update.log`; errors are no longer suppressed.

---

Thank you for using Salarvand System Management Tools.