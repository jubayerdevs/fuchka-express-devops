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

GitHub webhook: `https://YOUR-JENKINS-URL/github-webhook/`; enable GitHub hook trigger on the app job. Set job variables `DOCKERHUB_REPO`, `SHOP_HOST`, `SHOP_USER`, `SHOP_URL`, `SHOP_DEPLOY_DIR`. Never commit `.env`, passwords, keys, Terraform state, or credentials.

## Missions
- **1 Butler:** controller/agents setup instructions in `Jenkins-setup.md`. S1 must be captured from your actual Jenkins dashboard.
- **2 Morning Report:** `jenkins/Jenkinsfile.morning-report` collects host metrics, creates/publishes HTML, archives it, and marks F on disk threshold.
- **3 Two Kitchens:** `jenkins/Jenkinsfile.two-kitchens` supports `TARGET=linux|windows|both`; `both` uses parallel labelled agents.
- **4 Open Shop:** `app/Jenkinsfile` builds SHA-tagged images, pushes, deploys over SSH with Compose, health-checks and attempts rollback using the previous `.env`. Test rollback only on a disposable staging deployment.
- **5 Eid Rush:** Terraform creates a small EC2 and restricted Security Group; S3 backend uses native state lockfile. Create the bucket first, enable versioning/encryption, review costs and restrict SSH to your IP. AWS free-tier eligibility varies. `eid-over` is intentionally a guarded placeholder, not an active destroy command; teardown is irreversible and should be handled only by the AWS account owner after reviewing backups and plans.
- **6 Night Watchman:** `zabbix/docker-compose.yml` starts Zabbix server/web/PostgreSQL. Configure agents, auto-registration, HTTP health monitoring, triggers, Telegram/email, and War Room in the Zabbix UI; export your own dashboard/templates.
- **7 Chaos Night:** pipeline performs a synthetic incident drill only. It does not stop containers, exhaust CPU, or fill disks. Record MTTD/MTTR only from real timestamped monitoring events.
- **8 Postmortem:** complete the incident record and learning table below with actual results.

## Postmortem record
| Field | Your evidence |
|---|---|
| What happened | Safe synthetic incident simulation |
| When detected | Pending actual Zabbix alert |
| Root cause | Synthetic event; no service disrupted |
| Fix | Close simulation and verify monitoring is healthy |
| MTTD / MTTR | Not measured until real timestamps exist |
| Next time | Use isolated disposable lab, approved window, resource limits, rollback plan |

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
Every terminal screenshot must show `whoami && hostname && date`; every browser screenshot must show the URL bar. Add genuine PNG files under `screenshots/` and embed them here. Do not submit placeholders as proof.

| ID | Filename | Must show |
|---|---|---|
| S1 | `S1-butler.png` | System Message + both agents online |
| S2 | `S2-report-card.png` | Morning Report HTML grades |
| S3 | `S3-two-kitchens.png` | TARGET=both parallel stages green |
| S4 | `S4-shop-open.png` | Green deploy + branded app in browser |
| S5 | `S5-rollback.png` | Staging health-check failure + rollback log |
| S6 | `S6-eid-rush.png` | Approval, apply, EC2 console |
| S7 | `S7-eid-over.png` | Teardown evidence after owner authorization |
| S8 | `S8-war-room.png` | Zabbix dashboard and hosts |
| S9 | `S9-telegram.png` | Alert and resolved notification |
| S10 | `S10-chaos.png` | Safe simulation output + incident timeline |

### Screenshot gallery
![S1](screenshots/S1-butler.png)
![S2](screenshots/S2-report-card.png)
![S3](screenshots/S3-two-kitchens.png)
![S4](screenshots/S4-shop-open.png)
![S5](screenshots/S5-rollback.png)
![S6](screenshots/S6-eid-rush.png)
![S7](screenshots/S7-eid-over.png)
![S8](screenshots/S8-war-room.png)
![S9](screenshots/S9-telegram.png)
![S10](screenshots/S10-chaos.png)
