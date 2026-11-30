
# Ansible AWS Labs

Practical Infrastructure Automation project using Ansible and AWS.

The goal is to build an evolving automation platform, starting with a
local Ansible Control Node and AWS EC2 managed instances, and progressively
introducing reusable roles, dynamic inventory, security hardening,
AWS Systems Manager, and CI/CD automation.

## Architecture

### Current implementation

- Control Node: macOS (MacBook Neo)
- Managed Node: AWS EC2
- Operating System: Ubuntu 24.04 LTS
- Automation: Ansible Core
- Infrastructure provisioning: Terraform
- Connection: SSH with Ed25519 authentication
- Cloud provider: AWS (us-east-1)

### Target architecture

- GitHub Actions for CI/CD automation
- AWS IAM OIDC federation
- AWS Systems Manager for private instance management
- Reusable Ansible roles
- Dynamic AWS EC2 inventory
- Automated testing and linting

## Project responsibilities

| Component | Responsibility |
|---|---|
| Terraform | Infrastructure provisioning |
| Ansible | OS and application configuration |
| AWS IAM | Identity and access management |
| AWS Systems Manager | Secure node management |
| GitHub Actions | CI/CD orchestration |

## Learning roadmap

| Lab | Topic | Status |
|---|---|---|
| 01 | Ansible Fundamentals | Completed |
| 02 | Playbooks and Handlers | Completed |
| 03 | Roles and Reusability | Completed |
| 04 | AWS Dynamic Inventory | Planned |
| 05 | Security Hardening and Vault | Planned |
| 06 | Docker Deployment | Planned |
| 07 | AWS Systems Manager | Planned |
| 08 | CI/CD and Testing | Planned |

## Repository structure

- `ansible/`: Ansible configuration, inventory, playbooks and roles.
- `terraform/`: AWS lab infrastructure provisioning.
- `docs/`: Architecture, decisions, roadmap and lab documentation.

## Prerequisites

- macOS, Linux or another supported Ansible Control Node
- Python and Ansible Core
- AWS CLI
- Terraform
- AWS account with appropriately scoped IAM permissions
- SSH key pair for the initial SSH-based lab

## Getting started

Create and activate a Python virtual environment:

```bash
python3 -m venv .venv
source .venv/bin/activate
```

Install Ansible:

```bash
pip install ansible
```

Check the installation:

```bash
ansible --version
```

Enter the Ansible project directory:

```bash
cd ansible
```

Validate the inventory:

```bash
ansible-inventory --graph
```

Test connectivity:

```bash
ansible webservers -m ansible.builtin.ping
```

## Security

- Never commit private SSH keys.
- Never commit Terraform state files.
- Never commit real `terraform.tfvars` files.
- Never commit plaintext secrets or AWS credentials.
- Restrict inbound SSH access to trusted source IPs.
- Use IAM least privilege.
- Introduce OIDC and Systems Manager as the architecture evolves.

## Documentation

See the `docs/` directory for architecture decisions, implementation
details, lab instructions and validation evidence.

## License

MIT
