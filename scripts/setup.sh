#!/usr/bin/env bash
set -euo pipefail
cd ansible
python3 -m venv .venv && source .venv/bin/activate
pip install --upgrade pip "ansible-core>=2.16" ncclient
ansible-galaxy collection install -r requirements.yml --collections-path ./collections
echo "Ready. Edit inventories/production/hosts.yml and run preflight/dryrun/apply."
