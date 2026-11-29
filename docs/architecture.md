
# Architecture

## Overview

This project implements an Ansible-based configuration management architecture using AWS EC2 instances as managed nodes.

The architecture separates infrastructure provisioning from operating system and application configuration.

## Components

### Control Node

The Control Node runs on a local macOS workstation.

Responsibilities:

- Execute Ansible commands and playbooks.
- Maintain the Ansible project.
- Manage inventories and variables.
- Establish SSH connections to managed nodes.
- Execute configuration management tasks.

### Managed Node

The Managed Node is an AWS EC2 instance running Ubuntu Server 24.04 LTS.

Responsibilities:

- Receive remote Ansible commands.
- Execute configuration management tasks.
- Host applications and services.
- Provide system information through Ansible Facts.

Ansible does not need to be installed on the managed node for this SSH-based architecture.

### Infrastructure Provisioning

Terraform provisions the AWS infrastructure required by the labs.

Responsibilities:

- VPC and networking.
- Public subnet and routing.
- Internet Gateway.
- Security Groups.
- EC2 instances.
- SSH key pair association.

Ansible handles configuration management after infrastructure provisioning.

## Current Network Architecture

| Resource | Configuration |
|---|---|
| Cloud Provider | AWS |
| Region | us-east-1 |
| VPC CIDR | 10.20.0.0/16 |
| Public Subnet | 10.20.1.0/24 |
| EC2 Operating System | Ubuntu 24.04 LTS |
| Instance Type | t3.micro |
| Access | SSH |
| SSH Port | TCP/22 |

The Security Group restricts inbound SSH access to an explicitly authorized source CIDR.

Actual public IP addresses and credentials are intentionally excluded from this documentation.

## Connection Flow

```text
+----------------------------+
|       macOS Workstation    |
|                            |
|  Ansible Control Node      |
|  - Ansible Core             |
|  - Python Virtual Env       |
|  - SSH Private Key          |
+-------------+--------------+
              |
              | SSH / TCP 22
              |
              v
+----------------------------+
|          AWS VPC           |
|                            |
|  +----------------------+  |
|  |    Public Subnet     |  |
|  |                      |  |
|  |   Ubuntu EC2         |  |
|  |   Managed Node       |  |
|  +----------------------+  |
|                            |
+----------------------------+
```

## Security Principles

- SSH key-based authentication.
- Restricted inbound SSH access.
- Encrypted EBS volumes.
- IMDSv2 required on EC2.
- No private keys in source control.
- No AWS credentials in source control.
- Terraform state excluded from Git.
- Least-privilege IAM policies.

## Architecture Evolution

The project will progressively evolve toward:

1. Static inventory.
2. AWS Dynamic Inventory.
3. Reusable Ansible roles.
4. Security hardening.
5. Private EC2 administration using AWS Systems Manager.
6. CI/CD integration using GitHub Actions and IAM OIDC.

The local Control Node remains the initial execution environment. A cloud-hosted runner is not required for the current learning objectives.
