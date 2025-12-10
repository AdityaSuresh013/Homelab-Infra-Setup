
## Proxmox Homelab Infrastructure

*A self-hosted virtualization and automation environment for learning, experimentation, and DevOps workflows.*

[![Proxmox](https://img.shields.io/badge/Proxmox-virtualization-orange?logo=proxmox&logoColor=white)](https://www.proxmox.com/)
[![Docker](https://img.shields.io/badge/Docker-containerization-blue?logo=docker\&logoColor=white)](https://www.docker.com/)
[![Kubernetes](https://img.shields.io/badge/Kubernetes-k3s-326ce5?logo=kubernetes\&logoColor=white)](https://k3s.io/)
[![Ansible](https://img.shields.io/badge/Ansible-automation-navy?logo=ansible&logoColor=white)](https://www.ansible.com/)
[![Terraform](https://img.shields.io/badge/Terraform-IaC-844fba?logo=terraform\&logoColor=white)](https://developer.hashicorp.com/terraform)
---

## 📝 Table of Contents
1. [Overview](#-overview)
2. [Hardware Specifications](#-hardware-specifications)
3. [Virtual Machines & Containers](#-virtual-machines--containers)
4. [Core Services & Tools](#-core-services--tools)
5. [Automation Workflows](#-automation-workflows)
6. [Homelab Architecture](#-homelab-architecture)
7.  [Tech Stack](#-tech-stack)
8. [Future Plans](#-future-plans)
9. [License](#-license)
---

### 📘 Overview

This repository documents my self-hosted **Proxmox homelab** powered by **Proxmox VE**, designed to simulate production-like DevOps workflows in a local environment.
It serves as a platform for experimenting with **virtualization, orchestration, automation, monitoring, network management, and CI/CD pipelines** using open-source tools.


---

### 🖥️ Hardware Specifications

| Component   | Description                                     |
| ----------- | ----------------------------------------------- |
| **CPU**     | Intel Core i5-4440 (4 cores / 4 threads)        |
| **Memory**  | 16 GB DDR3 RAM                                  |
| **Storage** | 500 GB NVMe (primary) + 1 TB HDD (backups/data) |
| **Host OS** | Proxmox VE 8                                    |
| **Network** | Gigabit Ethernet + Tailscale VPN mesh           |

---

### 🧩 Virtual Machines & Containers

| Node               | Type | Purpose                                  |
| ------------------ | ---- | ---------------------------------------- |
| **ubuntu-lxc**     | LXC  | Lightweight tools and scripts            |
| **docker-test**    | LXC  | Docker testing                           |
| **k3s-master**     | LXC  | Kubernetes control plane                 |
| **k3s-node-01**    | LXC  | Worker node for Kubernetes cluster       |
| **k3s-node-02**    | LXC  | Worker node for Kubernetes cluster       |
| **Gitlab-CI**      | VM   | GitLab server (CI/CD experiments)        |
| **Ubuntu-DC**      | VM   | Core management and Ansible Terraform control      |
| **Windows-Server** | VM   | Windows service testing and remote admin           |
| **Debian-Server**  | VM   | Docker host — databases, web apps, and AI stack    |

---

### ⚙️ Core Services & Tools

#### Infrastructure & Orchestration

* **Proxmox VE** – Virtualization host for all VMs and LXCs
* **Terraform** – Provisions Proxmox resources using the Proxmox provider
* **Ansible** – Automates package installs, service setup, and configuration
* **K3s Cluster (1 master + 3 nodes)** – Lightweight Kubernetes for app deployments
* **Docker & Docker Compose** – Lightweight container management

#### Networking & Access

* **Tailscale** – Secure VPN for remote access to internal services
* **Nginx Proxy Manager (NPM)** – Reverse proxy with SSL and domain management
* **Local DNS** – Managed via Pi-hole

#### CI/CD & Automation

* **Gitea** – Self-hosted Git server
* **Gitea Actions** – Automated build and deployment pipelines
* **Ansible Playbooks** – Automated updates and service redeployments
* **n8n** – Low-code automation and workflow orchestration
* **ntfy** – Self-hosted push notification service for system alerts

#### AI & Search Stack

* **OpenWebUI + Ollama** – Local LLM interface and model inference
* **Kokoro-TTS** – Self-hosted TTS for OpenWebUI
* **SearXNG** – Privacy-focused metasearch engine for OpenWebUI

#### Databases & Storage

* **PostgreSQL & MySQL** – Running in Docker containers on the Debian server
* **Filebrowser** – Private cloud file storage
* **Samba Shares** – Local NAS and data backups
* **Minio** - Self-hosted S3 storage

#### Monitoring & Observability

* **Prometheus + Node Exporter + cAdvidor** – Metrics collection
* **Grafana** – Dashboards and visualization
* **Uptime Kuma** – Service uptime and health checks

---

### 🧰 Automation Workflows

* **Virtualization:**
  Proxmox manages VMs and LXCs for scalable infrastructure.
* **Infrastructure as Code (IaC):**
  Terraform defines and provisions VMs/LXCs in Proxmox.
* **Configuration Management:**
  Ansible automates OS setup, installs Docker, K3s agents, and NPM.
* **Containerization:**
  Docker for containerization and k3s for orchestration.
* **CI/CD:**
  Gitea Actions automatically deploy containers or update configs after commits.
* **Reverse Proxy:**
  NPM handles SSL (self-signed) and domain routing for all internal web services.
* **Monitoring:**
Grafana dashboards track CPU, memory, uptime metrics, and docker stats for VM, with alerts for key services.
* **Backup & Recovery:**
  Proxmox scheduled backups for VMs and LXCs stored on HDD, with rotation policy.

---

### 🖼️ Homelab Architecture

<img src="./Network/diagram.png" alt="Alt text" width="600">

---
### 🖥️ Tech stack

<table>
    <tr>
        <th>Logo</th>
        <th>Name</th>
        <th>Description</th>
    </tr>
    <tr>
        <td><img width="32" src="https://simpleicons.org/icons/ansible.svg"></td>
        <td><a href="https://www.ansible.com">Ansible</a></td>
        <td>Automate bare metal provisioning and configuration</td>
    </tr>
    <tr>
        <td><img width="32" src="https://www.docker.com/wp-content/uploads/2022/03/Moby-logo.png"></td>
        <td><a href="https://www.docker.com">Docker</a></td>
        <td>Ephemeral PXE server</td>
    </tr>
    <tr>
        <td><img width="32" src="https://upload.wikimedia.org/wikipedia/commons/b/bb/Gitea_Logo.svg"></td>
        <td><a href="https://gitea.com">Gitea</a></td>
        <td>Self-hosted Git service</td>
    </tr>
    <tr>
        <td><img width="32" src="https://grafana.com/static/img/menu/grafana2.svg"></td>
        <td><a href="https://grafana.com">Grafana</a></td>
        <td>Observability platform</td>
    </tr>
    <tr>
        <td><img width="32" src="https://helm.sh/img/helm.svg"></td>
        <td><a href="https://helm.sh">Helm</a></td>
        <td>The package manager for Kubernetes</td>
    </tr>
    <tr>
        <td><img width="32" src="https://avatars.githubusercontent.com/u/49319725"></td>
        <td><a href="https://k3s.io">K3s</a></td>
        <td>Lightweight distribution of Kubernetes</td>
    </tr>
    <tr>
        <td><img width="32" src="https://avatars.githubusercontent.com/u/1412239?s=200&v=4"></td>
        <td><a href="https://www.nginx.com">NGINX</a></td>
        <td>Kubernetes Ingress Controller</td>
    </tr>
    <tr>
        <td><img width="32" src="https://ntfy.sh/_next/static/media/logo.077f6a13.svg"></td>
        <td><a href="https://ntfy.sh">ntfy</a></td>
        <td>Notification service to send notifications to your phone or desktop</td>
    </tr>
        <tr>
        <td><img width="32" src="https://cdn.jsdelivr.net/gh/homarr-labs/dashboard-icons/png/pi-hole.png"></td>
        <td><a href="https://pi-hole.net">Pi-hole</a></td>
        <td>Ad-blocking and DNS service</td>
    </tr>
    <tr>
        <td><img width="32" src="https://avatars.githubusercontent.com/u/3380462"></td>
        <td><a href="https://prometheus.io">Prometheus</a></td>
        <td>Systems monitoring and alerting toolkit</td>
    </tr>
        <tr>
        <td><img width="32" src="https://cdn.jsdelivr.net/gh/homarr-labs/dashboard-icons/svg/proxmox-light.svg"></td>
        <td><a href="https://proxmox.com">Proxmox</a></td>
        <td>Virtualization platform</td>
    </tr>
    <tr>
        <td><img width="32" src="https://avatars.githubusercontent.com/u/48932923?s=200&v=4"></td>
        <td><a href="https://tailscale.com">Tailscale</a></td>
        <td>VPN without port forwarding</td>
    </tr>
</table>


---

### 🚀 Future Plans

* Integrate **Cloudflare tunnel** for secure internet access
* Expand k3s to a full multi-VM cluster with persistent storage
* Add **centralized logging** using Loki + Promtail
* Segment the network with **VLAN**s for improved security and network isolation.
* Automate SSL and DNS updates using **Cloudflare API**

---

### 📄 License

**License:** [MIT](LICENSE) © [Aditya S](https://github.com/AdityaSuresh013) 


---
