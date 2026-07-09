# Terraform Local AI & Monitoring Stack

A complete, professional Infrastructure-as-Code (IaC) project that automates the deployment of a local Large Language Model (LLM) chat interface and a container monitoring stack using **Terraform** and **Docker**.

---

## 🏗️ System Architecture

This repository manages the entire lifecycle of the AI chat application and its monitoring system. The workflow is automated via GitHub Actions and deployed locally onto a private Docker bridge network.

```mermaid
graph TD
    subgraph GitHub_Repo [GitHub Repository]
        A[GitHub Push / PR] --> B[GitHub Actions CI/CD]
    end

    subgraph CI_CD_Pipeline [CI/CD Validation]
        B --> C1[terraform fmt]
        B --> C2[terraform validate]
        B --> C3[terraform plan]
    end

    C2 --> D[Terraform IaC Deployer]

    subgraph Docker_Resources [Docker Layer]
        D --> E1[Docker Bridge Network: ai-network]
        D --> E2[Docker Volumes: Data Persistence]
        D --> E3[Docker Containers: Core Services]
    end

    subgraph AI_Chat_Stack [AI Chat Stack]
        E3 --> F1[Nginx Reverse Proxy]
        E3 --> F2[Open WebUI]
        E3 --> F3[Ollama Inference Engine]
        
        F1 -->|Port 80| F2
        F2 -->|Port 8080| F3
        F3 -->|Model Management| G[Local LLMs: Qwen2.5 / Llama 3 / Gemma]
    end

    subgraph Monitoring_Stack [Monitoring Stack]
        E3 --> H1[cAdvisor]
        E3 --> H2[Prometheus TSDB]
        E3 --> H3[Grafana Visualization]
        
        H1 -->|Gathers Container Metrics| H2
        H2 -->|Scrapes Targets| H3
        H3 -->|Queries & Dashboards| I[Container Monitoring Dashboard]
    end
```

---

## 🛠️ Stack Components

| Service | Category | Ports (Host:Container) | Description |
| :--- | :--- | :--- | :--- |
| **Nginx** | Gateway / Proxy | `80:80` | Entrypoint for the application, reverse-proxying incoming HTTP traffic to Open WebUI. |
| **Open WebUI** | Interface | *Internal Only* | User-friendly, feature-rich web frontend for interacting with running LLMs. |
| **Ollama** | LLM Engine | `11434:11434` | Manages local model downloads and serves the LLM inference API. |
| **cAdvisor** | Monitoring | `8081:8080` | Analyzes and exports resource usage (CPU, Memory, Network) of all active Docker containers. |
| **Prometheus** | Data Collection | `9090:9090` | Scrapes metric targets from cAdvisor and stores them in a time-series database. |
| **Grafana** | Visualization | `3001:3000` | Displays custom monitoring dashboards queried from the Prometheus database. |

---

## ⚙️ Automated CI/CD Workflow

The `.github/workflows/terraform.yml` file defines a comprehensive GitHub Actions workflow that executes validation steps on every push or pull request to the `main` branch:

1. **Syntax Check** (`terraform fmt -check`): Ensures HCL configuration matches official formatting rules.
2. **Code Validation** (`terraform validate`): Verifies the integrity and compatibility of all resources.
3. **Execution Dry-run** (`terraform plan`): Generates and reviews dry-run configurations to identify potential issues before applying.

---

## 🚀 Getting Started

### Prerequisites

* [Docker Desktop](https://www.docker.com/products/docker-desktop/) (ensure it is running and WSL2 backend is enabled on Windows).
* [Terraform CLI](https://developer.hashicorp.com/terraform/downloads) (v1.5.0 or later).

### Deployment

1. **Initialize Terraform**:
   ```bash
   terraform init
   ```

2. **Verify Configuration Validity**:
   ```bash
   terraform validate
   ```

3. **Deploy the Infrastructure**:
   ```bash
   terraform apply -auto-approve
   ```
   *(This will create the private bridge network, initialize the data volumes, start all containers, and trigger the background download of the default LLM model).*

---

## 📂 Configuration Mapping

* **Nginx Configuration**: Configured in [nginx.conf](file:///d:/terraform-ai-llm/nginx.conf) to proxy requests to `http://open-webui:8080` over the docker network.
* **Prometheus Targets**: Configured in [prometheus.yml](file:///d:/terraform-ai-llm/prometheus.yml) to scrape metrics from the `cadvisor` container every 15 seconds.
* **Default LLM Model**: Set to `qwen2.5:1.5b` in [model.tf](file:///d:/terraform-ai-llm/model.tf) (a lightweight and fast model suitable for system resource constraints).
