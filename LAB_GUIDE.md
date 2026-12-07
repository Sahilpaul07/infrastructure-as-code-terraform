# IaC lab
Install a supported Terraform CLI and AWS credentials using your organization/lab's identity mechanism. Prefer short-lived credentials; never paste them into .tf files. Start with `terraform fmt -check`, `terraform init -backend=false`, `terraform validate` (provider download requires network). These are not deployment. Review `terraform plan -out=lab.tfplan` for the selected account; execute apply only as your own lab action after review. Plan/state can contain sensitive data.

Starter fixes VPC10.42.0.0/16 and two subnets .1/.2. Refactor variables/CIDRs together if needed. Public route points to IGW; private route table local only. Web SG80 internet, DB3306 only web SG. Empty egress is intentional: add web→DB3306 and controlled bootstrap egress. Network alone does not ensure software is installed.

Implement web/public and DB/private EC2 resources with explicit region/architecture-compatible AMIs, volume policy, IMDSv2, tags and public-IP decisions. Use pre-baked DB AMI or explicitly provision private outbound package access/endpoints; an isolated VM cannot apt-install over the internet. Do not add a permanent public DB address as a shortcut. A single web+DB instance is network separation, NOT high availability. Real resilience needs multi-AZ/app/DB design and testing.

State maps managed resources; use protected remote state/locking if collaborating, .terraform.lock.hcl should be committed after init; ignore .terraform directories, state, plans and secret var files. No hardcoded DB password in user_data or state. Add outputs for web public IP after implementing compute.

Record desired resources and drift exercise. Use destroy on the lab configuration after evidence collection and verify actual instances, volumes, snapshots/IP allocations removed. Never target unrelated/shared resources.
