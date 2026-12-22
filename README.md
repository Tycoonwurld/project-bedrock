# Project Bedrock — AWS Deployment

## Architecture

Project Bedrock deploys the Online Boutique microservices application on Amazon EKS.

The infrastructure is provisioned with Terraform in AWS region `us-east-1`.

The architecture includes:
- An Amazon VPC with four subnets across two Availability Zones.
- An Internet Gateway and NAT Gateway.
- An Application Load Balancer (ALB) for external application access.
- An Amazon EKS cluster and managed node group.
- Amazon ECR repositories for the application microservices.
- Amazon ElastiCache Redis for caching.
- AWS Secrets Manager for sensitive configuration.
- GitHub Actions with OpenID Connect (OIDC) authentication for CI/CD.

See the architecture diagram in `architecture.png`.

## Prerequisites

The following tools and accounts are required:

- Windows 11 or a compatible operating system.
- Git and GitHub account.
- Terraform.
- AWS CLI.
- kubectl.
- Helm.
- Docker Desktop.
- An AWS account with the required permissions.
- A configured AWS CLI profile named `terraform-deployer`.

Verify the installations:

```powershell
terraform version
aws --version
kubectl version --client
helm version
docker --version
git --version
```

## Rehearsal on the AWS Emulator

The AWS emulator was used to rehearse infrastructure configuration and deployment workflows before working with the real AWS environment.

The emulator was accessed locally through:

```text
https://127.0.0.1:9297
```

Terraform supports emulator configuration through the `use_emulator` variable.

For real AWS deployment, set:

```hcl
use_emulator = false
```

Use the real AWS CLI profile for deployment and verification.

## Deploy

Navigate to the project directory:

```powershell
cd "C:\Users\SAM\Desktop\Assessment 1\project-bedrock"
```

Configure the AWS profile:

```powershell
$env:AWS_PROFILE = "terraform-deployer"
```

Initialize Terraform:

```powershell
terraform -chdir=terraform init
```

Check formatting and validate the configuration:

```powershell
terraform -chdir=terraform fmt -check
terraform -chdir=terraform validate
```

Review the infrastructure plan:

```powershell
terraform -chdir=terraform plan
```

Apply the infrastructure configuration:

```powershell
terraform -chdir=terraform apply
```

Configure kubectl to access the EKS cluster:

```powershell
aws eks update-kubeconfig --region us-east-1 --name project-bedrock-cluster --profile terraform-deployer
```

Check the Kubernetes workloads:

```powershell
kubectl get nodes
kubectl get pods -A
kubectl get ingress -A
```

Access the Online Boutique using the external address provided by the ALB ingress.

## Pipeline

GitHub Actions automates Terraform checks through the workflow in `.github/workflows/terraform.yml`.

The pipeline:
1. Checks out the GitHub repository.
2. Configures AWS credentials using GitHub OIDC.
3. Initializes Terraform.
4. Checks Terraform formatting.
5. Validates the Terraform configuration.
6. Runs a Terraform plan.

The GitHub Actions IAM role is:

```text
bedrock-github-actions-role
```

The trust policy restricts access to the Project Bedrock GitHub repository.

## Teardown

**Important:** Only perform the full teardown after the assessment grading has been published and the grading window has ended.

Follow this exact order:

1. Delete the ingress and wait until the ALB and its security groups have disappeared from the EC2 console.

```powershell
kubectl delete -f k8s/ingress.yaml
```

2. Uninstall the Helm releases:

```powershell
helm uninstall kps -n monitoring
helm uninstall onlineboutique -n online-boutique
helm uninstall aws-load-balancer-controller -n kube-system
```

3. Destroy the Terraform infrastructure:

```powershell
terraform -chdir=terraform destroy
```

4. After grading, delete the `bedrock-dev-view` access key if Terraform did not remove it. Then empty and delete the Terraform state bucket.

**Cost reminder:** EKS, the NAT gateway, the ALB and ElastiCache incur costs while running. Keep the stack running throughout the grading window.