# GCP CI/CD Pipeline with Terraform

A production-style automated deployment pipeline on Google Cloud Platform.

## Architecture
## What this project covers

- **Terraform** — Infrastructure as Code
- **Remote State** — stored in GCS bucket with versioning
- **Workspaces** — separate dev/staging/prod environments
- **Modules** — reusable Cloud Run module
- **Secret Manager** — secure password storage
- **Cloud Build** — automated CI/CD pipeline
- **Artifact Registry** — Docker image storage
- **Cloud Run** — serverless container deployment
- **IAM** — least-privilege service accounts

## How it works

1. Push code to `main` branch on GitHub
2. Cloud Build trigger fires automatically
3. Docker image is built and pushed to Artifact Registry
4. Cloud Run is updated with the new image
5. Zero manual steps — code to production in under 3 minutes

## Infrastructure Setup

```bash
cd terraform
terraform init
terraform workspace select default
terraform plan
terraform apply
```

## Environments

| Workspace | Purpose |
|-----------|---------|
| default   | Main infrastructure |
| dev       | Development testing |
| prod      | Production (isolated state) |

## Security

- Passwords stored in Secret Manager, never in code
- Dedicated service account with minimal permissions
- Docker images scanned via Artifact Registry
