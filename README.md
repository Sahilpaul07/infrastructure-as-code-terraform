# AWS Two-Tier Infrastructure using Terraform

## Project Overview
This project creates a two-tier AWS infrastructure using Terraform.

## Architecture
- Web Server: EC2 in Public Subnet
- Database Server: EC2 in Private Subnet
- VPC: 10.42.0.0/16
- Public Subnet: 10.42.1.0/24
- Private Subnet: 10.42.2.0/24
- Region: us-east-1

## AWS Services
- VPC, Subnets, Internet Gateway
- NAT Gateway and Route Tables
- Security Groups
- EC2 and AWS Systems Manager

## Security
- HTTP port 80 allowed to Web Server.
- MySQL port 3306 allowed only from Web Server Security Group.
- Database Server is in a private subnet.
- Terraform state and secrets are excluded from GitHub.

## Connectivity Test
Web Server successfully connected to the private MySQL database.
A test table was created, and data was inserted and retrieved successfully.

## Deployment Commands
- terraform init
- terraform validate
- terraform plan
- terraform apply
- terraform destroy

## Cleanup
Run terraform destroy after saving project screenshots.
