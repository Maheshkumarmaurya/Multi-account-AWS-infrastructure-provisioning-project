# AWS Terraform/Terragrunt Take-Home Challenge


## General Overview
- Implement the infrastructure for **two accounts** in both `dev` and `prod` environments.

### Account-Specific Requirements
#### **Dev Environment**
1. **Account 1 (dev-account-1)**:
   - 1 VPC with 1 private subnet.
   - 1 EC2 instance in the private subnet. Use smaller EC2 instance types (e.g., `t2.micro`).
   - 1 S3 bucket accessible by the EC2 instance. S3 buckets can be publicly accessible for testing purposes.

2. **Account 2 (dev-account-2)**:
   - 2 VPCs, each with 1 private subnet.
   - 2 EC2 instances (1 in each private subnet). Use smaller EC2 instance types (e.g., `t2.micro`).
   - 3 S3 buckets accessible by both EC2 instances. S3 buckets can be publicly accessible for testing purposes.

#### **Prod Environment**
1. **Account 1 (prod-account-1)**:
   - 1 VPC with 3 private subnets.
   - 1 EC2 instance in one of the private subnets. Use larger EC2 instance types (e.g., `t3.medium`).
   - 1 S3 bucket accessible only by the EC2 instance.

2. **Account 2 (prod-account-2)**:
   - 2 VPCs, each with 3 private subnets.
   - 2 EC2 instances (1 in private subnet of each VPC). Use larger EC2 instance types (e.g., `t3.medium`).
   - 3 S3 buckets accessible only by both EC2 instances
