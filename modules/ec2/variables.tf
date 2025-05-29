variable "name" {}
variable "ami_id" {}
variable "instance_type" {}
variable "subnet_ids" { type = list(string) }
variable "instance_count" { type = number }
variable "iam_instance_profile" { default = null }
variable "vpc_security_group_ids" {
  description = "List of security group IDs to associate with the EC2 instances"
  type        = list(string)
}


  
