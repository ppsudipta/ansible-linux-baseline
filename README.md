# Idempotent Linux Server Baseline (Ansible + Bash)

Automates baseline Linux server packages and host banner setup idempotently, paired with a quick Bash diagnostics script.

## Usage
```bash
ansible-playbook -i inventory.ini playbook.yml --check
ansible-playbook -i inventory.ini playbook.yml
bash scripts/health-check.sh
```

## Interview Talking Points & Troubleshooting
- **Idempotency Verification**: Running `playbook.yml` a second time should report `changed=0` for already-applied tasks, proving configuration drift is controlled.
- **Safe Rollout**: Always run `--check` first to preview changes before applying to target hosts.
