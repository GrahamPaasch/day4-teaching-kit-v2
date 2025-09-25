# Lab 4B — OSPF Hello/Dead Timers (Stretch)

**Objective**  
Apply OSPF hello/dead timer changes on a lab interface and verify neighbors return to FULL.

**Run**
```bash
ansible-playbook ansible/playbooks/site.yml -e target=canary -e hello=10 -e dead=40
```

**Notes**  
- Requires OSPF configured on the interface.
- Expect a brief adjacency flap; use small `serial` and canaries only.
