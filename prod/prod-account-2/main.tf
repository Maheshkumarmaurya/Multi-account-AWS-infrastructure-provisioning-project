provider "aws" {
  region  = var.region
  profile = var.profile
}


# Create multiple VPCs with private subnets
module "vpcs" {
  for_each = { for vpc in var.vpc_configs : vpc.name => vpc }

  source = "../../modules/vpc"

  name_prefix          = "${each.value.name}-"
  cidr_block           = each.value.cidr_block
  azs                  = var.azs
  private_subnet_count = each.value.private_subnet_count
  public_subnet_count  = each.value.public_subnet_count
}


# Create S3 buckets
module "s3_buckets" {
  source = "../../modules/s3"

  bucket_names            = var.bucket_names
  force_destroy           = var.force_destroy
  versioning_enabled      = var.versioning_enabled
  block_public_acls       = var.block_public_acls
  block_public_policy     = var.block_public_policy
  ignore_public_acls      = var.ignore_public_acls
  restrict_public_buckets = var.restrict_public_buckets
  object_ownership        = var.object_ownership
  tags                    = var.tags
  environment             = var.environment
  project                 = var.project
}

# Create IAM role for EC2 instances to access S3 buckets

module "iam_role" {
  source = "../../modules/iam"

  role_name      = "prod-ec2-s3-access"
  s3_bucket_arns = values(module.s3_buckets.bucket_arns)
}


resource "aws_security_group" "ec2_sg" {
  for_each = module.vpcs

  name        = "${each.key}-ec2-sg"
  description = "Security group for EC2 instances in ${each.key}"
  vpc_id      = each.value.vpc_id

  ingress {
    description = "Allow SSH"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "Allow HTTP"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    description = "Allow all outbound traffic"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "${each.key}-ec2-sg"
  }
}




# Create EC2 instances in each VPC
module "ec2_instances" {
  source = "../../modules/ec2"

  for_each = module.vpcs

  name                   = "${each.key}-ec2"
  ami_id                 = "ami-084568db4383264d4" # Example AMI ID
  instance_type          = "t3.medium"
  subnet_ids             = [each.value.private_subnet_ids[0]]
  instance_count         = 1
  vpc_security_group_ids = [aws_security_group.ec2_sg[each.key].id]
  iam_instance_profile   = module.iam_role.instance_profile
}

