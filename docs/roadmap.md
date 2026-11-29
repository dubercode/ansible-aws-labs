
# Project Roadmap

This roadmap defines the implementation phases for the Ansible AWS Labs project.

## Lab 01 — Ansible Fundamentals

Status: Completed

Objectives:

- [x] Install Ansible Core on macOS.
- [x] Configure Python virtual environment.
- [x] Generate SSH Ed25519 key pair.
- [x] Provision AWS EC2 managed node.
- [x] Configure SSH authentication.
- [x] Create static inventory.
- [x] Configure ansible.cfg.
- [x] Validate inventory discovery.
- [x] Validate remote connectivity using ansible.builtin.ping.

Remaining documentation and evidence:

- [ ] Execute additional ad-hoc commands.
- [ ] Collect Ansible Facts.
- [ ] Publish execution evidence.

## Lab 02 — Playbooks and Handlers

Status: Planned

Objectives:

- Understand YAML playbook structure.
- Learn Plays, Tasks, and Modules.
- Install and configure Nginx.
- Use privilege escalation with become.
- Implement handlers.
- Understand idempotency.
- Validate playbooks using syntax-check and check mode.

## Lab 03 — Ansible Roles

Status: Planned

Objectives:

- Create reusable Ansible roles.
- Understand role directory structure.
- Manage defaults and variables.
- Implement Jinja2 templates.
- Separate application configuration from orchestration.

## Lab 04 — AWS Dynamic Inventory

Status: Planned

Objectives:

- Install required AWS collections.
- Configure the EC2 inventory plugin.
- Discover EC2 instances dynamically.
- Filter instances using AWS tags.
- Organize inventory groups.

## Lab 05 — Security Hardening

Status: Planned

Objectives:

- Implement Ansible Vault.
- Manage sensitive variables.
- Configure SSH hardening.
- Manage Linux users and sudo privileges.
- Apply baseline security controls.
- Explore CIS Benchmark recommendations.

## Lab 06 — Application Deployment

Status: Planned

Objectives:

- Install Docker.
- Deploy containerized applications.
- Manage environment variables.
- Configure application services.
- Implement health checks.

## Lab 07 — AWS Systems Manager

Status: Planned

Objectives:

- Configure EC2 instances for Systems Manager.
- Use AWS Systems Manager Session Manager.
- Explore private EC2 administration.
- Reduce dependency on public SSH access.
- Implement IAM permissions for SSM.

## Lab 08 — CI/CD and Testing

Status: Planned

Objectives:

- Implement GitHub Actions workflows.
- Configure AWS IAM OIDC federation.
- Integrate ansible-lint.
- Explore Molecule testing.
- Automate validation and execution workflows.

## Long-Term Goals

- Production-oriented Ansible repository structure.
- Reusable automation components.
- Secure AWS access patterns.
- Automated testing and validation.
- Documented operational practices.
