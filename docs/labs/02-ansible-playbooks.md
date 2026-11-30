
# Lab 02 — Ansible Playbooks and Handlers

## Objective

Implement declarative server configuration using Ansible Playbooks.

The lab automates Nginx installation, service management, HTML deployment using Jinja2 templates, and event-driven service reloads through Ansible handlers.

## Environment

| Component | Configuration |
|---|---|
| Control Node | macOS |
| Ansible Core | 2.22.0 |
| Managed Node | AWS EC2 |
| Operating System | Ubuntu 24.04 LTS |
| Web Server | Nginx |
| Configuration Management | Ansible |
| Template Engine | Jinja2 |

## 1. Playbook Structure

File: `ansible/playbooks/nginx.yml`

The playbook defines the desired state of the Nginx server.

Implemented tasks:

- Update APT package cache.
- Install Nginx.
- Ensure the service is enabled and running.
- Deploy a custom HTML page.
- Reload Nginx when the template changes.

## 2. Nginx Installation

The `ansible.builtin.apt` module manages package installation.

```yaml
- name: Install Nginx
  ansible.builtin.apt:
    name: nginx
    state: present
```

The `ansible.builtin.service` module ensures that Nginx is running and enabled at boot.

```yaml
- name: Ensure Nginx service is enabled and running
  ansible.builtin.service:
    name: nginx
    state: started
    enabled: true
```

## 3. Jinja2 Templates

File: `ansible/templates/index.html.j2`

A Jinja2 template generates a customized HTML page.

The template uses Ansible Facts:

- `ansible_hostname`
- `ansible_distribution`
- `ansible_distribution_version`
- `ansible_architecture`

These variables provide runtime information about the managed node.

The template is deployed to:

`/var/www/html/index.html`

Using the `ansible.builtin.template` module:

```yaml
- name: Deploy custom Nginx index page
  ansible.builtin.template:
    src: ../templates/index.html.j2
    dest: /var/www/html/index.html
    owner: root
    group: root
    mode: "0644"
  notify: Reload Nginx
```

## 4. Ansible Handlers

Handlers execute only when notified by a task that reports a change.

```yaml
handlers:
  - name: Reload Nginx
    ansible.builtin.service:
      name: nginx
      state: reloaded
```

The template task triggers the handler through:

```yaml
notify: Reload Nginx
```

This avoids unnecessary service reloads when the deployed configuration has not changed.

## 5. Validation

Syntax validation:

```bash
ansible-playbook playbooks/nginx.yml --syntax-check
```

Deployment:

```bash
ansible-playbook playbooks/nginx.yml
```

HTTP validation from the managed node:

```bash
ansible webservers -m ansible.builtin.uri \
  -a "url=http://127.0.0.1 status_code=200 return_content=true"
```

## 6. Idempotency

The playbook was executed repeatedly to validate idempotency.

Expected behavior:

| Execution | Expected behavior |
|---|---|
| Initial deployment | Apply required changes |
| Subsequent execution | `changed=0` |
| Template modification | Deploy updated HTML |
| Template modification | Trigger Nginx handler |
| Subsequent execution | No unnecessary reload |

Ansible handlers are executed at the end of the play when notified.

## 7. Acceptance Criteria

- [x] Nginx installed.
- [x] Nginx service enabled.
- [x] Nginx service running.
- [x] Jinja2 template created.
- [x] HTML deployed to Nginx document root.
- [x] Ansible Facts rendered in HTML.
- [x] Handler configured.
- [x] Nginx reload triggered after template modification.
- [x] Playbook syntax validated.
- [x] HTTP response validated.
- [x] Idempotency validated.

## 8. Security Considerations

- Configuration is managed declaratively.
- HTML file permissions are explicitly defined.
- Privileged operations use Ansible become.
- SSH access remains restricted.
- No credentials or private keys are stored in the repository.

## Result

The EC2 managed node now runs Nginx with an automated HTML deployment workflow.

The lab demonstrates declarative configuration management, Jinja2 templating, event-driven handlers, and idempotent automation.
