# Simple EC2 with Terraform & Ansible

A minimal project that provisions an Ubuntu 24.04 EC2 instance on AWS using **Terraform** (saving the `.pem` key in your current working directory) and configures the OS with **curl**, **git**, **Docker**, and **K3s** using **Ansible**.

## Project Structure

```text
ec2-terraform-ansible/
├── terraform/
│   ├── providers.tf             # Terraform version, required providers, and AWS provider
│   ├── main.tf                  # EC2 instance, generated .pem key pair, security group, inventory
│   ├── variables.tf             # Configurable inputs (region, instance type, CIDR)
│   ├── outputs.tf               # Instance ID, public IP, .pem path, and SSH command
│   └── terraform.tfvars.example # Example variable overrides
└── ansible/
    ├── ansible.cfg              # Ansible defaults (uses inventory.ini)
    ├── playbook.yml             # Installs curl, git, Docker, and K3s
    └── inventory.ini.example    # Reference inventory format (auto-generated on apply)
```

## Prerequisites

- AWS credentials configured (`aws configure` or `AWS_ACCESS_KEY_ID` / `AWS_SECRET_ACCESS_KEY`)
- [Terraform](https://developer.hashicorp.com/terraform/install) >= 1.5
- [Ansible](https://docs.ansible.com/ansible/latest/installation_guide/index.html)

## Usage

### 1. Provision the EC2 instance with Terraform

Run Terraform from your working directory (for example, the project root):

```bash
cd ec2-terraform-ansible
terraform -chdir=terraform init
terraform -chdir=terraform apply
```

When `terraform apply` finishes:
- The private key is saved in **your current working directory** as `simple-ec2-key.pem` (`<instance_name>-key.pem`) with `0400` permissions.
- `ansible/inventory.ini` is automatically generated pointing to the EC2 public IP and that `.pem` file.

### 2. Configure the OS with Ansible

```bash
cd ansible
ansible-playbook playbook.yml
```

What `playbook.yml` installs:
- `curl`
- `git`
- `docker.io` (enabled, started, and `ubuntu` added to the `docker` group)
- `k3s` (installed and running with `--write-kubeconfig-mode 644`)

### 3. Clean up

```bash
cd ..
terraform -chdir=terraform destroy
```
