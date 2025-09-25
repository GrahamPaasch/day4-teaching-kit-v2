# Quick Commands (Day 4)
- Install collections: `ansible-galaxy collection install -r requirements.yml --collections-path ./collections`
- Preflight: `ansible-playbook playbooks/preflight.yml -e target=canary`
- Dry-run: `ansible-playbook playbooks/site.yml -e target=canary --check --diff`
- Apply: `ansible-playbook playbooks/site.yml -e target=canary`
- Expand: `ansible-playbook playbooks/site.yml -e target=prod --limit "site_dfw:&prod"`
