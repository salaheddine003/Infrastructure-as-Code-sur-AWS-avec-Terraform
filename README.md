# Infrastructure as Code on AWS with Terraform

<p>
  <img alt="Terraform" src="https://img.shields.io/badge/Terraform-1.5+-844FBA?style=for-the-badge&logo=terraform&logoColor=white">
  <img alt="AWS" src="https://img.shields.io/badge/AWS-Cloud-232F3E?style=for-the-badge&logo=amazonwebservices&logoColor=white">
  <img alt="IaC" src="https://img.shields.io/badge/Infrastructure_as_Code-DevOps-22C55E?style=for-the-badge">
</p>

Terraform labs for provisioning a modular AWS infrastructure with VPC, public subnets, security groups, EC2 instances, IAM resources, reusable modules, and remote state preparation.

Author: **Salaheddine ABBAR**

## Project Highlights

- AWS infrastructure defined with Terraform
- Dynamic Amazon Linux 2023 AMI lookup
- Public web server deployment with Apache through `user_data`
- SSH access restricted through a configurable `my_ip` variable
- Reusable `web-stack` module for environment-based deployments
- `dev` and `staging` environments managed with `for_each`
- IAM resources managed as code
- Optional S3 remote state configuration
- Optional Azure activation flag for multicloud experimentation

## Repository Structure

```text
lab1/
  novastream-jour1/
    main.tf
    variables.tf
    outputs.tf
    versions.tf
lab2/
  novastream-jour2/
    main.tf
    variables.tf
    outputs.tf
    versions.tf
    backend.s3.tf.example
    azure.tf.example
    modules/
      web-stack/
        main.tf
        variables.tf
        outputs.tf
rapport/
  rapport_lab1_lab2_novastream.pdf
```

## Lab 1 - Basic AWS Infrastructure

Lab 1 provisions a complete starter infrastructure:

| Component | Description |
| --- | --- |
| VPC | `10.0.0.0/16` |
| Public subnet | `10.0.1.0/24` |
| Internet access | Internet Gateway and public routing |
| Security Group | HTTP open, SSH restricted to `my_ip` |
| Compute | EC2 `t3.micro` on Amazon Linux 2023 |
| Bootstrap | Apache installed with `user_data` |
| Outputs | Public IP and web URL |

Run:

```bash
cd lab1/novastream-jour1
terraform init
terraform plan -var="my_ip=X.X.X.X/32"
terraform apply -var="my_ip=X.X.X.X/32"
```

Destroy:

```bash
terraform destroy -var="my_ip=X.X.X.X/32"
```

## Lab 2 - Modules, Environments, IAM and Remote State

Lab 2 transforms the first lab into a more professional Terraform structure:

- Reusable `web-stack` module
- Separate `dev` and `staging` environments
- Isolated VPCs per environment
- IAM group and user managed with Terraform
- S3 backend example for remote state
- Azure example kept optional with `enable_azure = false` by default

Run:

```bash
cd lab2/novastream-jour2
terraform init
terraform plan -var="my_ip=X.X.X.X/32"
terraform apply -var="my_ip=X.X.X.X/32"
```

Activate the S3 backend after the bucket exists:

```bash
cp backend.s3.tf.example backend.s3.tf
terraform init -migrate-state
```

## Main Variables

| Variable | Description | Required |
| --- | --- | --- |
| `my_ip` | Public IP in CIDR format for SSH access | Yes |
| `public_key_path` | Path to the SSH public key | No |
| `environments` | Map of environments and EC2 instance types | No |
| `enable_azure` | Enables optional Azure resources | No |

## Prerequisites

- Terraform `>= 1.5`
- AWS CLI configured with valid credentials
- SSH key pair

Configure AWS:

```bash
aws configure
```

Generate an SSH key:

```bash
ssh-keygen -t ed25519 -f ~/.ssh/novastream
```

## Report

The project includes a PDF report:

```text
rapport/rapport_lab1_lab2_novastream.pdf
```

## What This Project Demonstrates

- Practical Infrastructure as Code skills
- Clean Terraform project organization
- Reusable modules
- Environment-based infrastructure
- Cloud security basics
- Remote state preparation
- DevOps documentation discipline
