# Terraform & Docker – Automated Infrastructure Validation

## Overview

Automated Infrastructure Validation for the Terraform and Docker Infrastructure as Code assignment.

Terraform is used to provision an Nginx web server, an Alpine Linux test client, and a custom Docker network. The test client communicates with the web server using its container name. A shell script automatically validates HTTP connectivity and verifies the expected webpage content.

## Infrastructure

- Nginx container: `web`
- Alpine Linux container: `test-client`
- Docker network: `app-network`

## CI/CD Pipeline

GitHub Actions automatically triggers the CI/CD pipeline
whenever changes are pushed to the main branch.

The workflow builds a custom Docker image, deploys the
infrastructure using Terraform, verifies application
functionality, and destroys the infrastructure.

## Requirements

- Terraform
- Docker

## Deployment

```bash
docker build -t validation-web:latest .
terraform init
terraform fmt
terraform validate
terraform plan
terraform apply
```

## Verification

Check the running containers and network:

```bash
docker ps
docker network inspect app-network
```

Test communication between the containers:

```bash
docker exec test-client wget -qO- http://web
```

Run automated validation:

```bash
./test.sh
echo $?
```

The expected exit code is 0.

Test failure handling:

```bash
./test.sh "This content does not exist"
echo $?
```

The expected exit code is 1.


## Cleanup

```bash
terraform destroy
```