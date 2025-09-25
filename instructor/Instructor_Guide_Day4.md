# Day 4 Instructor Guide — Multi‑Vendor Configuration & Ansible

This is your **full script**: pacing, exact commands, what to say, how to handle problems, and how to assess student outcomes.
Use it together with `slides/Day4_MultiVendor_Ansible_slides.html`.

---

## Pacing (8 hours total)
**0:00–0:15** — Welcome, agenda, outcomes.  
**0:15–0:45** — Why Ansible + NETCONF/RESTCONF; when to add Nornir/pyATS.  
**0:45–1:15** — Inventory model + `ansible.cfg`.  
**1:15–2:10** — Walkthrough of the role/playbook; check/diff & commit‑confirm concepts.  
**2:10–2:25** — Break.  
**2:25–3:05** — Live demo: Preflight → Dry‑run → Apply to canaries → Validate → Confirm.  
**3:05–4:20** — Student Lab 4A (you roam & coach) + mini‑retrospective.  
**4:20–4:35** — Break.  
**4:35–5:20** — Stretch: Lab 4B intro & discussion of routing‑change guardrails.  
**5:20–6:00** — Troubleshooting clinic (guided by the decision tree, below).  
**6:00–6:30** — Artifact collection, rubric scoring, Q&A, preview of Day 5 capstone.

---

## Talk Track (key slides)

### Title & Agenda
- *“Today we operationalize safe, repeatable change across Cisco and Juniper. You’ll ship a VLAN + interface description across vendors with zero surprises.”*

### Best‑Practice Stack
- Emphasize **YANG models** and **transactions**: NETCONF/RESTCONF for config; gNMI/OpenConfig for state.
- Say explicitly: *“CLI is our break‑glass tool, not our strategy.”*

### Inventory Strategy
- Show the `platform × rollout` grouping.  
- Tip: put `commit_confirm_seconds` in `group_vars/junos.yml`.
- Callout: host_vars for device exceptions (different interface names).

### Idempotence & Safety
- Define idempotence in one line: *“Second run is a no‑op.”*
- Demo plan: `--check --diff` first; then apply with Junos confirm; only confirm after validation.

### Vendor Tasks
- IOS: `parents` for hierarchy, `save_when: modified`.  
- Junos: commit‑confirm; show the follow‑up “confirm commit” task gated by validation.

### Validation Gates
- Keep validations **cheap and precise** (one or two show commands).  
- Use `failed_when` to stop rollouts; show how to surface readable failures.

### Rollout Controls
- Start with **canaries**, use **serial** to bound concurrency; explain “blast radius.”  
- Circuit breaker pattern: *“If >20% of a batch fails, halt and investigate.”*

---

## Live Demo — exact sequence

From the repo root:
```bash
cd ansible
python3 -m venv .venv && source .venv/bin/activate
pip install --upgrade pip "ansible-core>=2.16" ncclient
ansible-galaxy collection install -r requirements.yml --collections-path ./collections
```

1) **Inventory**: edit `inventories/production/hosts.yml` with 1x IOS and 1x Junos canary.  
2) **Preflight** (proves reachability & collects facts):
```bash
ansible-playbook playbooks/preflight.yml -e target=canary
```
3) **Dry‑run & Diffs** (no changes; students should interpret diffs):
```bash
ansible-playbook playbooks/site.yml -e target=canary --check --diff
```
4) **Apply to canary** (watch Junos confirm/validate/confirm):
```bash
ansible-playbook playbooks/site.yml -e target=canary
```
5) **Idempotence proof**:
```bash
ansible-playbook playbooks/site.yml -e target=canary --check --diff
```
6) **Optional expansion**:
```bash
ansible-playbook playbooks/site.yml -e target=prod --limit "site_dfw:&prod" --diff
```

**What to narrate while it runs**
- Point to the specific vendor tasks that will run on each host (platform scoping).
- Call out the confirm timer on Junos and why validation comes before confirming.
- If a validation fails, explain how the play halts and Junos will auto‑rollback after the timer.

---

## Troubleshooting Decision Tree

1) **Transport fails?**  
   - IOS SSH: `ssh ansible@<ip>`; check AAA/ACL.  
   - Junos NETCONF: `telnet <ip> 830` or `show system services | match netconf`.  
   - Fix device services & firewalls before proceeding.

2) **Auth fails?**
   - Prefer SSH keys. If using passwords, test manually and store in Vault.

3) **Diff shows change but apply does nothing?**
   - Check interface names (host_vars).  
   - IOS: ensure you used `parents:` to target the right interface stanza.

4) **Concurrency spikes device CPU**
   - Lower `forks`, set `serial` to 10–25 for edge devices.

5) **Junos confirm expires**
   - Increase `commit_confirm_seconds` (e.g., 300). Watch task durations.

---

## Assessment (how to grade)
Use `instructor/Assessment_Rubric.md` to score: inventory hygiene, safety usage, Ansible proficiency, idempotence, validation, artifacts, communication, troubleshooting.

---

## FAQ & Teaching Tips
- *“Why Ansible over Netmiko?”* — Idempotence + transactions. Netmiko is break‑glass.  
- *“When Nornir?”* — When you need a long‑lived Python orchestrator with custom batching or multi‑protocol steps.  
- *“How big can we go?”* — Horizontally scale controllers; keep serial waves small; rely on inventories and tags.

---

## Alignment to the course curriculum
This day covers: **idempotent multi‑vendor config**, **Ansible intro**, and **lab practice** prior to the capstone. See the Day‑4 items in the revised curriculum. 
