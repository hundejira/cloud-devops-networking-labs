
# Cloud & DevOps Networking Lab Suite

This project demonstrates hands-on learning and practical applications in the fields of cloud computing, Docker, Kubernetes, and networking using real-world infrastructure-as-code (IaC) tools.

The lab includes:
- **Terraform** to provision GCP infrastructure (VPCs, subnets, VMs, firewall rules)
- **Linux networking** using namespaces, veth, and bridges
- **Docker** for containerizing applications and testing container networking
- **Kubernetes** deployment of Flask applications
- **Automated verification** using a custom Python script to inspect Terraform output

## 🔧 Technologies Used

- **Terraform** (Infrastructure as Code)
- **Google Cloud Platform (GCP)**
- **Docker**
- **Kubernetes**
- **Flask** (Python web app)
- **Python** (for automation)

## 📝 Setup Instructions

### Prerequisites
- **Terraform**
- **Docker** (optional for Docker part)
- **kubectl** (optional for Kubernetes part)
- **GCP Project & Service Account JSON key**

### How to Run Locally (Test the Flask app)

1. **Clone the repo:**
   ```bash
   git clone https://github.com/your-username/cloud-devops-networking-labs.git
   cd cloud-devops-networking-labs/test-app
   
