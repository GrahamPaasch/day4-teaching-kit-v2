# Q&A Bank (Day 4)

**Q: Why not just REST for everything?**  
A: Config wants transactions and well-defined models (YANG). NETCONF/RESTCONF provide that; vendor REST may not.

**Q: How large should a canary be?**  
A: 0.1–1% of fleet, but representative of device classes/sites.

**Q: How do we pick `serial` value?**  
A: Start with 10–25 per batch on edge; raise after observing CPU/latency and failure rate.

**Q: Where does Nornir fit?**  
A: When you need a long-lived orchestrator mixing NETCONF, gNMI, and REST with custom rate limiting and DB logging.

**Q: How to store secrets?**  
A: Ansible Vault or external secret manager; avoid plaintext in Git.
