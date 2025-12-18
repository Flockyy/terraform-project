# Terraform Project

This is a basic Terraform project configured for AWS.

## Prerequisites

- [Terraform](https://www.terraform.io/downloads.html) >= 1.0
- AWS account with appropriate credentials configured
- AWS CLI installed and configured (optional but recommended)

## Project Structure

```
.
├── main.tf                    # Main configuration with resources
├── variables.tf               # Input variable declarations
├── outputs.tf                 # Output value definitions
├── terraform.tfvars.example   # Example variable values
├── .gitignore                 # Git ignore rules
└── README.md                  # This file
```

## Getting Started

1. **Configure your variables**:
   ```bash
   cp terraform.tfvars.example terraform.tfvars
   # Edit terraform.tfvars with your values
   ```

2. **Initialize Terraform**:
   ```bash
   terraform init
   ```

3. **Review the execution plan**:
   ```bash
   terraform plan
   ```

4. **Apply the configuration**:
   ```bash
   terraform apply
   ```

5. **Destroy resources when done**:
   ```bash
   terraform destroy
   ```

## AWS Credentials

Ensure your AWS credentials are configured. You can set them using:

- AWS CLI: `aws configure`
- Environment variables: `AWS_ACCESS_KEY_ID` and `AWS_SECRET_ACCESS_KEY`
- AWS credentials file: `~/.aws/credentials`

## Customization

- Modify `main.tf` to add or change resources
- Update `variables.tf` to add new variables
- Edit `outputs.tf` to expose additional resource attributes
