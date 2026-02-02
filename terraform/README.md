Terraform to provision AWS CodePipeline + CodeBuild for this repo

Prerequisites
- AWS CLI configured with credentials that can create IAM, S3, CodeBuild, and CodePipeline resources
- Create an AWS CodeStar Connections connection to GitHub in the AWS Console and copy its ARN

Usage

1. Create a `terraform.tfvars` file next to this directory with values:

```hcl
aws_region = "us-east-1"
environment = "ci"
github_owner = "your-github-org-or-user"
github_repo = "your-repo-name"
github_branch = "main"
codestar_connection_arn = "arn:aws:codestar-connections:..."
```

2. From repo root run:

```bash
cd terraform
terraform init
terraform apply
```

3. After apply: the pipeline will be created and can be triggered by pushing to the configured branch.

Notes
- The pipeline uses `buildspec.yml` at the repo root to run tests and upload `artifacts/allure-results` to the S3 artifact bucket.
- Adjust `buildspec.yml` or CodeBuild image if you need additional dependencies.
