
# tf-mod2-vpc-lab (Terraform + GCP VPC Lab)

This lab builds the Module 2 VPC infrastructure using Terraform:

- 2 VPCs: tf-mod2-lab1-vpc1, tf-mod2-lab1-vpc2
- 3 subnets: sub1 in vpc1, sub2 & sub3 in vpc2
- 4 VMs: vm1 in sub1; vm2 & vm3 in sub2; vm4 in sub3
- 2 firewall rules (one per VPC): allow ICMP + TCP 22/1234 from 0.0.0.0/0
- vm1 & vm2 install `netcat-traditional` and `ncat` via startup-script

## Prereqs
- Terraform installed
- gcloud installed + authenticated
- A GCP project
- A service account JSON key file

## Run

From this folder:

```bash
terraform init

terraform apply \
  -var="project_id=YOUR_PROJECT_ID" \
  -var="credentials_file=/path/to/key.json"
