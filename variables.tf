variable "region" {
  type    = string
  default = "us-east-1"
}
variable "name_prefix" {
  type    = string
  default = "student-iac"
}
variable "vpc_cidr" {
  type    = string
  default = "10.42.0.0/16"
  validation {
    condition     = var.vpc_cidr == "10.42.0.0/16"
    error_message = "Starter subnets assume 10.42.0.0/16. Refactor all subnet CIDRs before changing the VPC."
  }
}
variable "availability_zone" {
  type    = string
  default = "us-east-1a"
}
variable "ami_id" {
  type    = string
  default = "ami-0b9493369813fed42"
}

variable "instance_type" {
  type    = string
  default = "t3.micro"
}
variable "iam_instance_profile_name" {
  type    = string
  default = "student-iac-ec2-ssm-role"
}