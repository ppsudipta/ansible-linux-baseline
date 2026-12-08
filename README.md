# Idempotent Linux Server Baseline — Ansible & Bash Lab

A small configuration-management project that automates baseline Linux package and host-banner configuration, with a Bash health-check utility.

> **Project classification:** Independent technical lab. The repository demonstrates Ansible automation patterns; it is not evidence of a particular employer fleet size or production hardening programme.

## Engineering objectives

- Express host configuration as declarative Ansible tasks.
- Make repeated execution safe through idempotent task design.
- Preview changes before applying them.
- Pair configuration automation with a lightweight host diagnostic script.

## Repository workflow

Preview the proposed changes:

```bash
ansible-playbook -i inventory.ini playbook.yml --check
```

Apply the baseline:

```bash
ansible-playbook -i inventory.ini playbook.yml
```

Run the diagnostic helper:

```bash
bash scripts/health-check.sh
```

## Design and operational reasoning

### Idempotency and convergence
The desired outcome is a host that converges to the declared baseline. Running the playbook again after successful convergence should not report unnecessary changes. This makes repeatability a practical validation signal and reduces dependence on manual server edits.

### Check mode and change safety
Use `--check` to preview supported task changes before applying them. Check mode is not a substitute for testing on a representative non-production host; some modules cannot fully predict runtime effects in check mode.

### Inventory discipline
Keep environment-specific inventory and credentials out of public source control. For team use, separate development, staging and production inventories and protect access to privileged hosts.

## Validation checklist

- Confirm the inventory targets only the intended test host.
- Run check mode and review the proposed changes.
- Apply the playbook to a disposable or approved host.
- Run the playbook a second time and inspect the changed/ok counts.
- Execute the health-check script and review service/resource output.

## Scope and future extensions

The current README documents package and host-banner baseline automation plus a Bash diagnostic script. SSH hardening, firewall policy, sysctl tuning, systemd enforcement, secret management and fleet-wide rollout controls should only be added to the project description after those capabilities are implemented and tested.

Potential next increments include role-based task organization, explicit supported-OS handling, handlers, Molecule tests, CI linting and staged inventory rollout.

## Repository

https://github.com/ppsudipta/ansible-linux-baseline
