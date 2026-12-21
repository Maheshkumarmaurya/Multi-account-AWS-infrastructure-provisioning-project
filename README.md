# Multi-Account AWS Infrastructure with Terraform

Terraform project that provisions isolated infrastructure across four AWS accounts (two dev, two prod) from a shared set of reusable modules.

## Architecture

| Account | VPCs | Private subnets | EC2 | S3 buckets | S3 access |
|---|---|---|---|---|---|
| dev-account-1 | 1 | 1 | 1 × t2.micro | 1 | EC2 instance |
| dev-account-2 | 2 | 1 per VPC | 2 × t2.micro | 3 | Both EC2 instances |
| prod-account-1 | 1 | 3 | 1 × t3.medium | 1 | EC2 instance only |
| prod-account-2 | 2 | 3 per VPC | 2 × t3.medium | 3 | Both EC2 instances only |

Dev uses smaller instances and simpler networking; prod spreads subnets across availability zones and keeps buckets restricted to the instances that need them.

## Project structure

```
.
├── modules/
│   ├── vpc/   # VPC with subnets spread across availability zones
│   ├── ec2/   # EC2 instances in private subnets
│   ├── iam/   # EC2 instance role and profile for S3 access
│   └── s3/    # Buckets named <name>-<environment>-<account-id>
├── dev/
│   ├── dev-account-1/
│   └── dev-account-2/
└── prod/
    ├── prod-account-1/
    └── prod-account-2/
```

## Design choices

- **Reusable modules:** each account composes the same VPC, EC2, IAM and S3 modules, so every environment is built the same way.
- **Account isolation:** each account has its own root configuration and Terraform state, and uses its own AWS CLI profile.
- **Least-privilege access:** EC2 instances get S3 access through an IAM role and instance profile instead of access keys.
- **Secure S3 defaults:** buckets have versioning and a public access block, and names include the environment and account ID to avoid collisions.
- **Scales with config:** multiple VPCs and instances are created with `for_each` over input variables, not copied code.

## Usage

```bash
cd dev/dev-account-1      # or any other account folder
terraform init
terraform plan
terraform apply
```

Set the region and AWS CLI profile for each account in its `variables.tf`.

## Tech

Terraform · AWS (VPC, EC2, IAM, S3)
