
# Lab 01 — Ansible Fundamentals

## Objective

Establish a working Ansible environment and validate remote administration of an AWS EC2 Ubuntu instance.

This lab introduces the fundamental Ansible architecture and the communication between a Control Node and Managed Nodes.

## Environment

| Component | Value |
|---|---|
| Control Node | macOS |
| Ansible Core | 2.22.0 |
| Python | 3.14.7 |
| Managed Node | AWS EC2 |
| Operating System | Ubuntu 24.04 LTS |
| Instance Type | t3.micro |
| Connection | SSH |
| SSH Authentication | Ed25519 |
| AWS Region | us-east-1 |

## Architecture

The MacBook operates as the Ansible Control Node.

The AWS EC2 Ubuntu instance operates as the Managed Node.

Ansible connects to the managed node over SSH and executes remote modules.

## 1. Create Python Virtual Environment

From the repository root:

```bash
python3 -m venv .venv
source .venv/bin/activate
```

Install Ansible:

```bash
python -m pip install --upgrade pip
python -m pip install ansible
```

Validate installation:

```bash
ansible --version
```

## 2. SSH Authentication

Generate an Ed25519 key pair:

```bash
ssh-keygen -t ed25519 \
  -f ~/.ssh/ansible-aws-lab \
  -C "ansible-aws-lab"
```

Set private key permissions:

```bash
chmod 600 ~/.ssh/ansible-aws-lab
```

Load the key into the SSH agent:

```bash
eval "$(ssh-agent -s)"
ssh-add ~/.ssh/ansible-aws-lab
```

Validate SSH connectivity:

```bash
ssh -i ~/.ssh/ansible-aws-lab ubuntu@<EC2_PUBLIC_IP>
```

Replace `<EC2_PUBLIC_IP>` with the actual public IP of the managed instance.

## 3. Ansible Configuration

File:

`ansible/ansible.cfg`

```ini
[defaults]
inventory = ./inventory/hosts.yml
remote_user = ubuntu
private_key_file = ~/.ssh/ansible-aws-lab
host_key_checking = True
interpreter_python = auto_silent
timeout = 30

[ssh_connection]
pipelining = True
```

Important: Execute Ansible commands from the `ansible/` directory so Ansible automatically discovers this configuration file.

Validate:

```bash
ansible --version
```

The output should show the path to `ansible/ansible.cfg`.

## 4. Static Inventory

File:

`ansible/inventory/hosts.yml`

Example:

```yaml
---
all:
  children:
    webservers:
      hosts:
        ansible-node-01:
          ansible_host: <EC2_PUBLIC_IP>
          ansible_user: ubuntu
```

The inventory defines a group named `webservers` containing one managed node.

The actual inventory file is local and should not be committed with real infrastructure addresses.

## 5. Inventory Validation

Run from the `ansible/` directory:

```bash
ansible-inventory --graph
```

Expected output:

```text
@all:
  |--@ungrouped:
  |--@webservers:
  |  |--ansible-node-01
```

Inspect host variables:

```bash
ansible-inventory --host ansible-node-01
```

List managed hosts:

```bash
ansible all --list-hosts
```

## 6. Connectivity Validation

Execute the Ansible ping module:

```bash
ansible webservers -m ansible.builtin.ping
```

Expected output:

```text
ansible-node-01 | SUCCESS => {
    "changed": false,
    "ping": "pong"
}
```

The ping module validates Ansible connectivity and remote Python module execution. It is not an ICMP network ping.

## 7. Ad-hoc Commands

Ad-hoc commands execute individual tasks without creating a playbook.

Identify the remote user:

```bash
ansible webservers \
  -m ansible.builtin.command \
  -a "whoami"
```

Identify the remote hostname:

```bash
ansible webservers \
  -m ansible.builtin.command \
  -a "hostname"
```

Check system uptime:

```bash
ansible webservers \
  -m ansible.builtin.command \
  -a "uptime"
```

Inspect filesystem usage:

```bash
ansible webservers \
  -m ansible.builtin.command \
  -a "df -h"
```

## 8. Ansible Facts

Ansible Facts are system information collected from managed nodes.

Collect all available facts:

```bash
ansible webservers -m ansible.builtin.setup
```

Filter distribution information:

```bash
ansible webservers \
  -m ansible.builtin.setup \
  -a "filter=ansible_distribution*"
```

Facts can be used in playbooks to make configuration decisions based on the managed node's operating system, architecture, network interfaces, and other system attributes.

## 9. Acceptance Criteria

- [x] Ansible Core installed.
- [x] Python virtual environment configured.
- [x] SSH key pair generated.
- [x] SSH authentication validated.
- [x] Ansible configuration loaded.
- [x] Static inventory configured.
- [x] Managed node discovered.
- [x] Ansible ping successful.
- [x] Ad-hoc commands executed and documented.
- [x] Ansible Facts collected.
- [x] Evidence published.

## 10. Security Considerations

- Private SSH keys must never be committed.
- Real inventory files must remain outside source control.
- SSH access must remain restricted to trusted source addresses.
- AWS credentials must not be stored in Git.
- Terraform state and variable files must be excluded from Git.

## Result

The initial Ansible Control Node / Managed Node architecture has been established.

The environment is ready for the next lab, which introduces declarative configuration management through Ansible Playbooks.
