
# Lab 03 — Ansible Roles

## Objective

Refactor the Nginx configuration from Lab 02 into a reusable Ansible Role.

This lab demonstrates role directory structure, variable management, Jinja2 templates, handlers, idempotency, and separation of configuration from orchestration.

## Architecture

- Control Node: macOS with Ansible Core
- Managed Node: AWS EC2 running Ubuntu 24.04 LTS
- Configuration management: Ansible
- Web server: Nginx
- Connection: SSH using Ed25519

## Role structure

```text
ansible/
├── ansible.cfg
├── inventory/
├── playbooks/
│   └── nginx.yml
└── roles/
    └── nginx/
        ├── defaults/
        │   └── main.yml
        ├── handlers/
        │   └── main.yml
        ├── tasks/
        │   └── main.yml
        └── templates/
            └── index.html.j2
```

## Implementation

### Defaults

The role defines configurable defaults in `defaults/main.yml`:

- Nginx package and service names
- Document root
- Template filename
- File ownership and permissions
- APT cache validity period

These variables allow the role to be reused with different configuration values.

### Tasks

`tasks/main.yml` is responsible for:

1. Updating the APT package cache.
2. Installing Nginx.
3. Ensuring the service is enabled and running.
4. Deploying the Jinja2 index template.

### Handlers

The role implements a `Reload Nginx` handler.

The template task uses `notify` to trigger the handler only when Ansible detects a change in the deployed file.

### Templates

The Jinja2 template dynamically renders managed-node information:

- Hostname
- Operating system
- Distribution version
- Architecture

Facts are accessed through `ansible_facts`.

### Orchestration

The main playbook delegates configuration to the role:

```yaml
---
- name: Configure Nginx web server
  hosts: webservers
  become: true
  gather_facts: true

  roles:
    - nginx
```

This keeps orchestration separate from application configuration.

## Validation

### Syntax validation

```bash
ansible-playbook playbooks/nginx.yml --syntax-check
```

### Connectivity

```bash
ansible webservers -m ansible.builtin.ping
```

### Handler validation

The template was modified to trigger the `Reload Nginx` handler.

Expected behavior:

- Template task reports `changed`.
- Handler executes successfully.
- Nginx reload completes without errors.

### Idempotency

The playbook was executed again without modifying configuration.

Result:

```text
ok=5
changed=0
unreachable=0
failed=0
```

No unnecessary changes were performed and the handler was not triggered.

### HTTP validation

The managed node was queried locally through Ansible:

```bash
ansible webservers -b -m ansible.builtin.uri \
  -a 'url=http://127.0.0.1 status_code=200 return_content=true'
```

Result:

- HTTP status: 200
- Server: nginx/1.24.0 (Ubuntu)
- Content-Type: text/html
- Rendered HTML successfully returned.

## Learning outcomes

- Created a reusable Ansible Role.
- Understood standard role directory structure.
- Managed configurable defaults.
- Implemented Jinja2 templates.
- Implemented conditional handler execution.
- Validated idempotency.
- Separated application configuration from orchestration.

## Status

Completed.
