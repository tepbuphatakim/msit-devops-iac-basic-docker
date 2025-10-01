# Terraform Infrastructure as Code

Simple guide to run this Terraform configuration.

## Quick Start Commands

1. Initialize Terraform:

```bash
terraform init
```

2. Review changes:

```bash
terraform plan
```

3. Apply changes:

```bash
terraform apply
```

Type 'yes' when prompted to confirm.

4. To destroy infrastructure:

```bash
terraform destroy
```

Type 'yes' when prompted to confirm.

## Additional Commands

- Format code:

```bash
terraform fmt
```

- Validate configuration:

```bash
terraform validate
```

## Notes

- Always review the plan before applying changes
- Keep sensitive data in `.tfvars` files (not committed to git)
- State files are automatically ignored by `.gitignore`
