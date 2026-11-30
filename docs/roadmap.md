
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

- [x] Execute additional ad-hoc commands.
- [x] Collect Ansible Facts.
- [x] Publish execution evidence.


## Lab 02 — Playbooks and Handlers

Status: Completed

Objectives:

- [x] Understand YAML playbook structure.
- [x] Implement Plays, Tasks, and Modules.
- [x] Install Nginx using ansible.builtin.apt.
- [x] Configure service state using ansible.builtin.service.
- [x] Implement privilege escalation with become.
- [x] Deploy HTML using Jinja2 templates.
- [x] Implement handlers using notify.
- [x] Reload Nginx when the template changes.
- [x] Validate playbook syntax.
- [x] Verify HTTP response.
- [x] Validate idempotency through repeated execution.

## Lab 03 — Ansible Roles

Status: Completed

- [x] Create reusable Ansible roles.
- [x] Understand role directory structure.
- [x] Manage defaults and variables.
- [x] Implement Jinja2 templates.
- [x] Separate application configuration from orchestration.
- [x] Validate handler execution.
- [x] Validate idempotency.
- [x] Validate HTTP response.
- [x] Document implementation and results.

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
