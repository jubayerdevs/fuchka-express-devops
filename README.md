# Fuchka Express DevOps
**Owner:** Jubayer Ahmed | **GitHub:** `jubayerdevs`

> Starter repository for the 8-mission assignment. This is source/configuration, not proof that external services are installed or running. Replace `CHANGE_ME`, configure Jenkins credentials, execute in your own lab, and add genuine screenshots.

## Signature flavor
**Jubayer's Jhal-Tetul Fuchka 🌶️**

## Architecture
```mermaid
flowchart TD
 GH[GitHub push + webhook] --> J[Jenkins controller]
 J --> L[Linux agent: shop]
 J --> W[Windows agent: accounts-pc]
 J --> DH[Docker Hub images tagged by Git SHA]
 DH --> FE[Frontend / Nginx]
 FE --> API[ASP.NET Core API]
 API --> DB[(PostgreSQL)]
 Z[Zabbix server + web + PostgreSQL] --> A1[shop Agent 2]
 Z --> A2[accounts-pc Agent 2]
 Z --> A3[Eid EC2 Agent 2]
 J --> TF[Terraform pipeline] --> EC2[AWS EC2 + Security Group]
```

## Layout
`app/` application + Docker Compose + Jenkinsfile; `jenkins/` mission pipelines; `scripts/linux/` and `scripts/windows/` kitchen scripts; `terraform/` AWS configuration; `zabbix/` monitoring stack; `screenshots/` evidence.

## Setup and credentials
Install Jenkins LTS on Linux as a systemd service and Windows using the official MSI. Complete both web setup wizards. Create admin `jubayerdevs-admin`, System Message `Fuchka Express CI: run by Jubayer Ahmed`, Linux SSH node `shop` label `linux`, and Windows inbound node `accounts-pc` label `windows`. See `Jenkins-setup.md`.

Install Jenkins plugins: Pipeline, Git, GitHub, SSH Agent, HTML Publisher, Credentials Binding, AWS Credentials. Create credentials:
- `dockerhub-creds` (username/password)
- `shop-ssh` (SSH private key)
- `shop-db-password` (secret text)
- `aws-credentials` (AWS access key/secret)


## What I learned
| Problem | Resolution |
|---|---|
| Different agent launch methods | SSH for Linux; inbound for Windows |
| Secrets in source are unsafe | Jenkins Credentials and Zabbix secrets |
| Need reproducible deployment | Docker images tagged with short Git SHA |
| Health check can fail after deploy | Preserve prior deployment config and attempt rollback |
| Remote Terraform state | S3 backend with encryption/versioning and lockfile |
| Evidence must be authentic | Capture actual UI/terminal and embed screenshots |

## Required screenshots
Screenshot in the folder.
