# aws-iac-templates

CloudFormation IAC templates for a multi-service deployment on AWS (each branch = each project).

## Architecture

- **Web frontends** — S3 + CloudFront distributions (main web, secondary web)
- **API services** — Elastic Beanstalk (.NET 8 on Amazon Linux 2023 or Windows/IIS)
- **Lambda services** — Container-based Lambdas: SQS/SNS-triggered service, scheduled container job
- **Additional S3 buckets** — documents, pdf, common

## Usage

1. Copy `params.json` and fill in all `<placeholder>` values for your environment.
2. Update `STACK_NAME` and `S3_BUCKET` in `iac.sh` to match your project.
3. Run the deployment:

```bash
# Deploy
./iac.sh deploy

# Create a change set (for review before applying)
./iac.sh changeset
```

## Template files

| File | Description |
|------|-------------|
| `main.yml` | Root orchestrator — references all nested stacks |
| `api-service.yml` | Elastic Beanstalk app (.NET 8 on Linux) with full IAM permissions |
| `api-service-2.yml` | Elastic Beanstalk app (.NET 8 on Linux) with minimal IAM permissions |
| `windows-api-service.yml` | Elastic Beanstalk app (Windows Server 2025 / IIS 10.0) |
| `web-cloudfront.yml` | S3 + CloudFront distribution with OAC |
| `lambda-service.yml` | Lambda + SQS + SNS (queue-triggered container Lambda) |
| `container-lambda-service.yml` | Scheduled container Lambda (EventBridge rate trigger) |
| `additional-resources.yml` | Supporting S3 buckets (documents, pdf, common) |
