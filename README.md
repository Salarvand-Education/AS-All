# Salarvand System Management Tools

An all-in-one interactive launcher for server administration tools.

## Quick install

```bash
sudo bash -c "$(curl -fsSL https://raw.githubusercontent.com/Salarvand-Education/AS-All/main/Menu.sh)"
```

## Available tools

- **UFW Manager** — SSH-aware firewall management; adds SSH rules before
  enabling or resetting UFW.
- **Hetzner Abuse** — atomic blocklist updates, private/local network
  protection, exceptions, disable/recovery, and uninstall.
- **Config VPS for Direct** — configure a VPS for direct use.
- **Automated Reboot** — schedule automated reboots.
- **HAProxy Setup** — install and configure HAProxy.
- **Unbound DNS** — set up a local DNS resolver.
- **Server Defender** — optional SSH port change with firewall preparation,
  `sshd -t` validation, service detection, and rollback.
- **AS-BBR Network Optimizer** — network optimization.
- **Enable Root SSH** — enable root SSH access.
- **Fail2Ban Setup** — protect against brute-force attacks.
- **Port Forwarder** — forward ports with an Xray tunnel inbound.
- **AS-Tunnel** — Traefik TCP tunnels.
- **6to4 Tunnel** — configure 6to4 tunnels.

## Launcher safety

The launcher downloads each selected script to a temporary file, checks that
the download is non-empty, runs `bash -n` before execution, and reports the
real download/execution exit code. A failed `curl` no longer looks like a
successful empty `bash -c` invocation.

## Requirements

- Root access
- Debian/Ubuntu-based system for the firewall/SSH tools
- Internet access to download the selected tool

## Important recovery note

For Hetzner Abuse, use **Disable blocking / restore access** or:

```bash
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