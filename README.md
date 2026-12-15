# Terraform Project 3: AWS EC2 Provisioning with Dynamic Security Groups

## Project Overview

This project demonstrates the use of **Terraform (Infrastructure as Code)** to provision AWS infrastructure in an automated and repeatable manner.

The project provisions an Amazon EC2 instance and configures its Security Group using Terraform variables, lists, maps, and dynamic blocks.

The primary objective is to make infrastructure configuration more reusable, manageable, and scalable.

## Technologies Used

- Terraform
- Amazon Web Services (AWS)
- Amazon EC2
- AWS Security Groups
- HashiCorp Configuration Language (HCL)

## Infrastructure Components

### 1. EC2 Instance
Provisioned an AWS EC2 instance with:
- Instance type selected through a Terraform list variable.
- AMI configured through an input variable.
- Custom resource tags.
- An attached Security Group.

### 2. Security Group
Created an AWS Security Group to manage inbound and outbound network traffic.

**Inbound rules:**
- HTTP – TCP port 80
- HTTPS – TCP port 443

**Outbound rules:**
- All protocols and ports.

### 3. Dynamic Blocks
Implemented Terraform dynamic blocks to generate multiple ingress rules from a list of allowed ports.

This reduces repetitive configuration and makes it easier to modify network rules by updating a single variable.

## Terraform Concepts Demonstrated

- Terraform initialization and validation.
- Input variables and default values.
- Lists and maps.
- Variable interpolation.
- Dynamic blocks.
- Resource dependencies and references.
- Terraform outputs.
- Terraform state management.
- Infrastructure provisioning using AWS.

## Project Structure

```text
T_Project_3/
├── main.tf
├── variable.tf
├── output.tf
├── terraform.tfvars.example
├── .terraform.lock.hcl
├── .gitignore
└── README.md
```

## Deployment Instructions

### Prerequisites

- Terraform installed.
- An AWS account.
- AWS CLI installed and configured.
- Appropriate AWS IAM permissions.
- A valid AMI ID for the selected AWS region.

### Step 1: Clone the Repository

```bash
git clone https://github.com/David150-150/terraform-aws-foodapp.git
cd terraform-aws-foodapp
```

### Step 2: Initialize Terraform

```bash
terraform init
```

### Step 3: Configure Variables

Create your local variable file:

```bash
cp terraform.tfvars.example terraform.tfvars
```

Update `terraform.tfvars` with a valid AMI ID and your preferred configuration.

### Step 4: Validate Configuration

```bash
terraform validate
```

### Step 5: Generate an Execution Plan

```bash
terraform plan -out=tfplan
```

### Step 6: Provision Infrastructure

```bash
terraform apply tfplan
```

### Step 7: View Outputs

```bash
terraform output
```

## Cleanup

To avoid unnecessary AWS charges after testing, destroy the provisioned infrastructure:

```bash
terraform destroy
```

Review the proposed changes before confirming.

## Security Considerations

- AWS credentials are configured outside the Terraform source files.
- Terraform state files and saved plans are excluded from version control.
- Local `.tfvars` files are excluded from version control.
- The example variable file contains placeholders rather than actual environment-specific values.
- Ingress rules should be restricted to trusted IP addresses where public access is not required.

## Learning Outcome

This project strengthened my practical understanding of Terraform-based AWS infrastructure provisioning, particularly resource relationships, dynamic configuration, variable management, and automated network security configuration.

---

**Author:** David Kusi

**GitHub:** [David150-150](https://github.com/David150-150)

**Repository:** [terraform-aws-foodapp](https://github.com/David150-150/terraform-aws-foodapp)
