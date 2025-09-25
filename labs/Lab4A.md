# Lab 4A — Multi‑Vendor VLAN + Interface Descriptions (Instructor-ready)

**Objective**  
Safely create VLAN **`{{ vlan_id }}`** (name **`{{ vlan_name }}`**) and set an access‑port description on IOS‑XE + Junos with: check/diff → apply → validate → (Junos) confirm commit.

## Student Steps
1. Clone the repo, create venv, install Ansible + collections (see README).
2. Edit `ansible/inventories/production/hosts.yml` → put your two canary devices.
3. Adjust `group_vars/*` for a real interface name on each platform.
4. Preflight:
   ```bash
   ansible-playbook ansible/playbooks/preflight.yml -e target=canary
   ```
5. Dry‑run:
   ```bash
   ansible-playbook ansible/playbooks/site.yml -e target=canary --check --diff
   ```
6. Apply:
   ```bash
   ansible-playbook ansible/playbooks/site.yml -e target=canary
   ```
7. Re‑run with `--check --diff` to prove idempotence (expect no changes).

## Deliverables
- Screenshots or saved text of diff previews.
- Post‑change validation outputs for both devices.
- One paragraph: what guardrails protected you from a bad push today?
