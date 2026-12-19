# Linux Fleet Baseline Automation | Ansible

Repeatable host configuration and diagnostic automation with bounded sequential rollout, supported OS checks and explicit inventory selection. Intended for controlled infrastructure environments.

## Operation
Populate a private inventory for approved Linux hosts; the committed inventory contains no active target. Review each change first.
```sh
ansible-playbook -i inventory.ini playbook.yml --check --diff
ansible-playbook -i inventory.ini playbook.yml --limit APPROVED_HOST
bash scripts/health-check.sh
```

The playbook converges diagnostic packages and a managed MOTD, processes one host at a time and stops on unexpected errors. The health script collects resource and socket information. Debian and RedHat families are supported in the task design; CI checks Ubuntu convergence twice and asserts zero changes on the second pass.

## Change control
Keep privileged credentials outside Git; use a reviewed inventory, staging host, maintenance window and SSH host-key verification. This baseline does not modify SSH or firewall settings. Revert a configuration change through an approved playbook revision; package rollback requires specific version and dependency planning.

Independent implementation; CI validation results are available in Actions. Fleet-wide deployment and broader OS testing remain explicit release gates rather than claims.

[Operations and release contract](docs/operations.md) · [Validation workflow](.github/workflows/validate.yml)
