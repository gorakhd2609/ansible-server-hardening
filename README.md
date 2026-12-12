# Ansible Server Hardening

![lint](https://github.com/YOUR_GITHUB_USERNAME/ansible-server-hardening/actions/workflows/lint.yml/badge.svg)
![Ansible](https://img.shields.io/badge/ansible-core-black?logo=ansible)
![License](https://img.shields.io/badge/license-MIT-blue)

One command to **scan, harden and re-scan** a fleet of Debian/Ubuntu servers, with proof of improvement from **Lynis**.

![Architecture preview](docs/architecture-preview.png)\n\n![Dashboard concept preview](docs/dashboard-concept.png)\n\n> The dashboard image is a conceptual portfolio visual, not a deployed application. Actual Lynis score charts are generated only after running the playbook and collecting `reports/summary.json`.

## What it does

| Role | Hardening applied |
|------|-------------------|
| `ssh_hardening` | Key-only login, no root, modern ciphers/KEX/MACs, `AllowUsers`, timeouts, banner. Config is validated with `sshd -t` and a **lock-out guard** aborts if the connection user has no authorized key |
| `firewall` | ufw default-deny inbound, rate-limited SSH, allow-list of app ports |
| `fail2ban` | `sshd` jail (aggressive mode), ufw ban action, tunable ban/find/retry |
| `auditd` | Rules for identity files, sudoers, SSH config, logins, time changes, mounts, deletions, module loading; optional immutable mode |
| `cis_baseline` | CIS-aligned sysctl, disabled filesystems/protocols, password policy, file permissions, no core dumps, auto security updates |
| `lynis` | Runs before and after, parses the hardening index, saves raw reports and `reports/summary.json` |

```mermaid
flowchart LR
  A[Lynis scan BEFORE] --> B[SSH] --> C[Firewall] --> D[Fail2ban] --> E[auditd] --> F[CIS baseline] --> G[Lynis scan AFTER] --> H[summary.json + preview PNG]
```

## Quick start\n\nReplace `YOUR_GITHUB_USERNAME` in the badge and clone URL after creating your GitHub repository.

```bash
git clone https://github.com/YOUR_GITHUB_USERNAME/ansible-server-hardening && cd ansible-server-hardening
make deps                                  # installs ansible.posix + community.general
$EDITOR inventory/hosts.ini group_vars/all.yml   # your servers, keys, open ports
make check                                 # dry run (no scans)
make harden                                # scan -> harden -> scan
make report                                # builds docs/lynis-before-after.png
```

Run one piece only: `ansible-playbook site.yml --tags ssh,firewall`.
Harden two hosts at a time: `-e hardening_batch_size=2`.

## Safety notes

- **Test on a throwaway VM first.** Keep a second SSH session open during the first run.
- Add your public key via `ssh_authorized_keys` or make sure it is already installed. The playbook refuses to continue otherwise.
- Docker/Kubernetes hosts need `net.ipv4.ip_forward: 1`. Override it in `cis_baseline_sysctl`.
- `auditd_immutable: true` locks audit rules until reboot.
- A high Lynis score is a useful signal, not proof of security.

## Results

Fill in from your own run (`reports/summary.json`):

| Host | Before | After | Warnings before -> after |
|------|--------|-------|--------------------------|
| web01 | _ | _ | _ |

## Ideas to extend

AIDE file integrity, AppArmor profiles, `rkhunter`, RHEL/Rocky support (firewalld + SELinux), Molecule tests, shipping audit logs to a SIEM.

## License

MIT
