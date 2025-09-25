# Demo Script — exact commands & narration

1) Show tree of `ansible/` and point out `roles/multivendor_change`.
2) Open `inventories/production/hosts.yml` and paste two canaries.
3) Run:
   - `ansible-galaxy collection install -r requirements.yml --collections-path ./collections`
   - `ansible-playbook playbooks/preflight.yml -e target=canary`
4) Dry-run:
   - `ansible-playbook playbooks/site.yml -e target=canary --check --diff`
   Narrate: see how diffs are vendor-specific.
5) Apply:
   - `ansible-playbook playbooks/site.yml -e target=canary`
   Narrate: Junos sets confirm timer; validation passes; then confirm commit.
6) Proof:
   - `ansible-playbook playbooks/site.yml -e target=canary --check --diff`
   Expect no changes.
7) Optional: widen rollout with `--limit` and `serial` settings.
