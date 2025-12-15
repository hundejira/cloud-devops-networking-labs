# Cloud Networking (Terraform + GCP)

This section contains cloud networking labs built on **Google Cloud Platform (GCP)** using **Terraform**.

The goal is to demonstrate practical understanding of:
- Virtual Private Clouds (VPCs)
- Subnets and IP addressing
- Firewall rules
- VM placement and isolation
- Infrastructure as Code (IaC)
- Automated infrastructure inspection

---

## 📂 Contents

### `tf-mod1-demo/`
A basic Terraform example that provisions:
- A single VM
- Default VPC networking

Purpose:
- Learn Terraform fundamentals
- Understand basic VM provisioning

---

### `tf-mod2-vpc-lab/`
A full multi-VPC networking lab that provisions:
- 2 VPCs
- 3 subnets
- 4 virtual machines
- Firewall rules controlling ICMP and TCP traffic

This lab focuses on:
- VPC isolation
- Internal vs external connectivity
- Firewall behavior
- Network validation using ping and netcat

---

### `cloud-extract/`
Automation and inspection tools for cloud infrastructure.

Includes:
- `cloud-extract.py` – course-provided automated checker
- `simple_cloud_extract.py` – custom Python tool that parses Terraform JSON output and summarizes deployed resources

Purpose:
- Inspect Terraform-created infrastructure
- Understand how infrastructure validation tools work

---

### `test-app/`
A small Flask-based test application used to:
- Validate network connectivity
- Test firewall rules
- Demonstrate app deployment on VMs, Docker, and Kubernetes

Endpoints:
- `/health`
- `/hello`
- `/info`

---

## 🧪 Typical Workflow

1. Deploy infrastructure with Terraform:
   ```bash
   terraform apply
