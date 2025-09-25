# Day 4 — Multi‑Vendor Configuration & Ansible (Teaching Kit v2)

This is a turnkey folder for **Day 4** of the course. It includes a self‑contained HTML slide deck, comprehensive instructor guide, a fuller Ansible role, labs, and offline fixtures.

## Quick start
```bash
cd ansible
python3 -m venv .venv && source .venv/bin/activate
pip install --upgrade pip "ansible-core>=2.16" ncclient
ansible-galaxy collection install -r requirements.yml --collections-path ./collections
# Edit inventories/production/hosts.yml for your canaries, then:
ansible-playbook playbooks/preflight.yml -e target=canary
ansible-playbook playbooks/site.yml -e target=canary --check --diff
ansible-playbook playbooks/site.yml -e target=canary
```

## Contents
- `slides/Day4_MultiVendor_Ansible_slides.html` — open in browser; press **N** to toggle notes.
- `instructor/` — full script, lesson plan, demo script, troubleshooting, Q&A bank, rubric.
- `ansible/` — real role (`roles/multivendor_change`) and `site.yml` driving it.
- `labs/` — Lab 4A (primary) and 4B (stretch).
- `offline_fixtures/` — sample show command outputs for teaching without devices.
- `cheatsheets/` — quick commands at a glance.
