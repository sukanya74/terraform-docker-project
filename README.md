# terraform-docker-project

Intermediate Terraform project that provisions **Nginx + Redis** containers on a shared Docker bridge network — fully local, no cloud account required.

## Project Structure

```
.
├── main.tf                        # Root module: wires everything together
├── variables.tf                   # Input variables
├── outputs.tf                     # Useful outputs (URLs, IDs)
├── modules/
│   ├── network/                   # Docker bridge network
│   ├── nginx/                     # Nginx container + healthcheck
│   └── redis/                     # Redis container + healthcheck + hardening
├── environments/
│   ├── dev/terraform.tfvars       # Dev environment values
│   └── prod/terraform.tfvars      # Prod environment values
└── .github/workflows/terraform.yml  # CI: fmt, validate, plan on PR
```

## Prerequisites

- [Terraform >= 1.5](https://developer.hashicorp.com/terraform/install)
- [Docker](https://docs.docker.com/get-docker/) running locally

## Usage

### Dev environment

```bash
terraform init
terraform plan -var-file=environments/dev/terraform.tfvars
terraform apply -var-file=environments/dev/terraform.tfvars
```

Nginx will be available at **http://localhost:8080**
Redis will be available at **localhost:6379**

### Prod environment

```bash
terraform plan -var-file=environments/prod/terraform.tfvars
terraform apply -var-file=environments/prod/terraform.tfvars
```

### Tear down

```bash
terraform destroy -var-file=environments/dev/terraform.tfvars
```

## Key Concepts Demonstrated

| Concept | Where |
|---|---|
| Module composition | `main.tf` → `modules/*` |
| Input validation | `variables.tf` (`validation` block) |
| `depends_on` between modules | `module.nginx` depends on `module.redis` |
| Container healthchecks | `modules/nginx/main.tf`, `modules/redis/main.tf` |
| Redis hardening | Disabled `FLUSHALL` / `CONFIG` commands |
| Per-environment tfvars | `environments/dev/`, `environments/prod/` |
| GitHub Actions CI | `.github/workflows/terraform.yml` |

## CI Pipeline

On every PR/push to `main`, the pipeline:
1. Checks `terraform fmt`
2. Runs `terraform validate`
3. Runs `terraform plan` (dev) and uploads the plan as an artifact

## Pushing to GitHub

```bash
git init
git add .
git commit -m "feat: initial terraform docker project"
git remote add origin https://github.com/<your-username>/terraform-docker-project.git
git push -u origin main
```
