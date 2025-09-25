# Troubleshooting Playbook (Day 4)

## Quick probes
- IOS SSH: `ssh -v ansible@IP` (watch auth method & cipher negotiation).
- NETCONF: `ssh -p 830 ansible@IP` → look for `netconf` subsystem banner.
- Firewall: ensure mgmt ACL allows SSH/NETCONF sources.

## Common fixes
- Add device host keys to `~/.ssh/known_hosts` to avoid prompts.
- Increase `command_timeout` for slow devices.
- Use `-vvv` to see module params; check templated values.

## Rollback tactics
- Junos: rely on commit‑confirm auto‑rollback; or run `rollback 1 | commit`.
- IOS: run compensating play that deletes VLAN or removes description (provided as role var toggle).

## When nothing works
- Drop to single host with `--limit <hostname>` and `-vvv`.
- Capture logs from `logs/ansible.log` and include in student artifacts.
