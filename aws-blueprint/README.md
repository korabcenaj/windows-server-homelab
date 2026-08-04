# Enterprise Hybrid Cloud & Ops Blueprint

An enterprise-grade, portfolio-ready hybrid cloud infrastructure architecture built on **AWS**, **Terraform (IaC)**, **Ansible**, **AWS Client VPN (Mutual TLS)**, and a containerized **Prometheus & Grafana Observability Stack**.

Designed under strict **Free-Tier Compliant ($0.00 infrastructure cost)** and enterprise zero-trust security standards.

---

## 📐 Architecture & Hybrid Network Topology

```
                  ┌────────────────────────────────────────────────────────┐
                  │                 Local Admin / Homelab                  │
                  │             (OpenVPN Client / 10.100.0.0/22)           │
                  └──────────────────────────┬─────────────────────────────┘
                                             │
                                  AWS Client VPN Endpoint (Mutual TLS)
                                             │
┌────────────────────────────────────────────v───────────────────────────────────────────┐
│ AWS VPC (10.0.0.0/16) - eu-north-1                                                     │
│                                                                                        │
│   ┌─────────────────────────────────────┐   ┌──────────────────────────────────────┐   │
│   │ Public Subnet (10.0.1.0/24)         │   │ Private Subnet (10.0.2.0/24)         │   │
│   │                                     │   │                                      │   │
│   │  [Ubuntu 24.04 LTS Node]            │   │  [Windows Server 2022 Base]          │   │
│   │  • Public IPv4: 16.16.201.174       │   │  • Private IP: 10.0.2.35             │   │
│   │  • Private IP: 10.0.1.160           │   │  • Public IPv4: NONE (0)             │   │
│   │  • Roles: SSH Bastion, Docker Host, │   │  • Services: Windows Exporter (9182) │   │
│   │    Prometheus (9090), Grafana (3000)│   │    WinRM Management (5985)           │   │
│   │  • Exporters: Node Exporter (9100)  │   │                                      │   │
│   └─────────────────────────────────────┘   └──────────────────────────────────────┘   │
└────────────────────────────────────────────────────────────────────────────────────────┘
```

---

## 🚀 Key Project Highlights

### 1. Cost & Infrastructure Optimization
* **Strict $0.00 Budget Compliance**: Replaced public NAT Gateways ($32/mo) with internal Bastion file relay and route table rules.
* **Storage Footprint**: Total EBS storage locked to 38 GB across Ubuntu (8 GB) and Windows Server (30 GB snapshot).
* **IPv4 Cost Mitigation**: Zero public IPv4 addresses assigned to private compute nodes.

### 2. Infrastructure as Code (Terraform)
* **Modular Architecture**: Clean separation into `vpc`, `security`, `compute`, and `vpn` modules.
* **Automated Mutual TLS**: TLS Root CA, Server Cert, and Client Key generation via HashiCorp `tls` provider, automatically imported into **AWS Certificate Manager (ACM)**.
* **Zero-Trust Security Groups**: Admin SSH/VPN access strictly bound to source IP (`185.164.142.199/32`).

### 3. Automated Configuration Management (Ansible)
* **Linux Hardening & Exporters**: Automated installation of system packages, `node_exporter` v1.8.2 systemd service, and Docker Engine.
* **Windows Remote Management**: Configured `windows_exporter` v0.29.0, WinRM listener rules, and Windows Firewall ICMP policies via `winrm` transport.

### 4. Unified Observability & Telemetry
* **Prometheus & Grafana Stack**: Deployed via Docker Compose on the Linux node.
* **Real-Time Dashboards**: Pre-provisioned `Enterprise Hybrid Infrastructure Overview` dashboard monitoring CPU, memory, and disk IO for both Linux and Windows nodes.

---

## 🛠️ Repository Directory Structure

```text
.
├── terraform/
│   ├── main.tf                 # Root orchestration & module instantiation
│   ├── variables.tf            # Global variables
│   ├── outputs.tf              # Infrastructure IP & DNS outputs
│   ├── terraform.tfvars        # Environment parameters
│   └── modules/
│       ├── vpc/                # Custom VPC, Internet Gateway, Subnets
│       ├── security/           # Dynamic Security Group rules
│       ├── compute/            # Ubuntu & Windows Server 2022 EC2 instances
│       └── vpn/                # AWS Client VPN & ACM Certificates
├── ansible/
│   ├── inventory.ini           # Node inventory
│   ├── ansible.cfg             # Transport and SSH settings
│   └── playbooks/
│       ├── site.yml            # Master playbook entrypoint
│       ├── linux.yml           # Linux Bastion configuration
│       └── windows.yml         # Windows Server configuration
└── observability/
    ├── docker-compose.yml      # Prometheus & Grafana stack
    ├── prometheus/
    │   └── prometheus.yml      # Multi-target telemetry scrape config
    └── grafana/
        ├── provisioning/       # Auto-provisioned datasources & providers
        └── dashboards/         # Hybrid infrastructure JSON dashboards
```

---

## 📊 Live Verification & Telemetry Status

* **Prometheus Scrape Status**: `http://16.16.201.174:9090/targets`
  * `linux_node` (`10.0.1.160:9100`): **UP** (`health: up`)
  * `windows_node` (`10.0.2.35:9182`): **UP** (`health: up`)
* **Grafana Dashboard**: `http://16.16.201.174:3000` (User: `admin` / Password: `EnterpriseOps2026!`)
* **AWS Client VPN Profile**: [client-config.ovpn](file:///home/dev/Documents/aws/client-config.ovpn)

---

## 👤 Author
Designed and implemented as an Enterprise Hybrid Cloud Showcase project.
