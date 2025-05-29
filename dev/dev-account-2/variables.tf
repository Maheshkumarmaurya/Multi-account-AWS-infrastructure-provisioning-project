variable "region" {
  description = "AWS region"
  type        = string
  default     = "us-east-1"
}

variable "profile" {
  description = "AWS CLI profile"
  type        = string
  default     = "dev-account-2"
}

variable "project" {
  description = "Project name"
  type        = string
  default     = "my-app-dev-2"
}

variable "environment" {
  description = "Environment name"
  type        = string
  default     = "dev"
}

variable "vpc_configs" {
  description = "List of VPC configurations"
  type = list(object({
    name                 = string
    cidr_block           = string
    private_subnet_count = number
    public_subnet_count  = number
  }))
  default = [
    {
      name                 = "dev-2-vpc-1"
      cidr_block           = "10.100.0.0/16"
      private_subnet_count = 1
      public_subnet_count  = 1
    },
    {
      name                 = "dev-2-vpc-2"
      cidr_block           = "10.200.0.0/16"
      private_subnet_count = 1
      public_subnet_count  = 1
    }
  ]
}

variable "azs" {
  description = "List of availability zones"
  type        = list(string)
  default     = ["us-east-1a", "us-east-1b", "us-east-1c"]
}

variable "bucket_names" {
  description = "List of S3 bucket names"
  type        = list(string)
  default     = ["dev-account-2-bucket-1", "dev-aaccount-2bucket-2", "dev-account-bucket-3"]
}

variable "force_destroy" {
  description = "Force destroy S3 buckets"
  type        = bool
  default     = false
}

variable "versioning_enabled" {
  description = "Enable versioning on S3 buckets"
  type        = bool
  default     = true
}

variable "block_public_acls" {
  description = "Block public ACLs on S3 buckets"
  type        = bool
  default     = false
}

variable "block_public_policy" {
  description = "Block public policies on S3 buckets"
  type        = bool
  default     = false
}

variable "ignore_public_acls" {
  description = "Ignore public ACLs on S3 buckets"
  type        = bool
  default     = true
}

variable "restrict_public_buckets" {
  description = "Restrict public buckets"
  type        = bool
  default     = true
}

variable "object_ownership" {
  description = "Object ownership setting for S3 buckets"
  type        = string
  default     = "BucketOwnerEnforced"
}

variable "tags" {
  description = "A map of tags to assign to resources"
  type        = map(string)
  default = {
    Environment = "Dev-2"
    Owner       = "Ops"
  }
}
