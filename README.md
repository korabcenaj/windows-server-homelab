# Self-Hosted Windows Server Environment & Observability

Enterprise-grade hybrid cloud environment featuring Windows Server 2022 and Linux compute nodes managed with Ansible, Terraform, and AWS Client VPN.

## Key Capabilities
- **Zero-Trust VPC Subnetting**: Windows Server node running in a private subnet without public IPv4 exposure.
- **WinRM & Exporters**: Automated installation of `windows_exporter` (port 9182) and WinRM management via Ansible.
- **Prometheus & Grafana**: Multi-target telemetry scraping across Linux and Windows compute instances.
