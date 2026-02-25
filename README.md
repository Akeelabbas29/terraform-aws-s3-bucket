# Terraform AWS S3 Bucket

Terraform module for provisioning AWS S3 buckets with security best practices.

## Resources Created

- **S3 Bucket** with configurable settings:
  - Server-side encryption (AES256 or KMS)
  - Versioning (enabled by default)
  - Public access blocked by default
  - Lifecycle policies (optional)
  - CORS configuration (optional)
  - Custom bucket policies (optional)

## Prerequisites

- Terraform >= 1.0
- AWS credentials configured
- AWS account with S3 permissions

## Variables

| Variable | Description | Default | Sensitive |
|----------|-------------|---------|-----------|
| `aws_region` | AWS region | `us-east-1` | No |
| `project_name` | Project name for naming | `realm9` | No |
| `environment` | Environment (dev, staging, prod) | `dev` | No |
| `bucket_name` | Custom bucket name (auto-generated if empty) | `""` | No |
| `versioning_enabled` | Enable versioning | `true` | No |
| `force_destroy` | Allow destroy with objects inside | `false` | No |
| `block_public_access` | Block all public access | `true` | No |
| `kms_key_arn` | KMS key ARN for encryption | `""` | **Yes** |
| `bucket_policy` | JSON bucket policy | `""` | No |
| `lifecycle_rules` | Lifecycle rule definitions | `[]` | No |
| `cors_rules` | CORS rule definitions | `[]` | No |
| `tags` | Additional resource tags | `{}` | No |

## Usage

### Using Realm9 Platform

1. Push this code to a Git repository
2. Create a Terraform workspace in Realm9 pointing to this repository
3. Configure AWS credentials in the workspace
4. Set variables as needed
5. Run plan, then apply

### Local Testing

```bash
terraform init
terraform plan
terraform apply
terraform destroy
```

### Example: Bucket with Lifecycle Rules

```hcl
# terraform.tfvars
project_name       = "my-app"
environment        = "prod"
versioning_enabled = true

lifecycle_rules = [
  {
    id                                 = "archive-logs"
    enabled                            = true
    prefix                             = "logs/"
    transition_days                    = 30
    transition_storage_class           = "STANDARD_IA"
    expiration_days                    = 365
    noncurrent_version_expiration_days = 90
  },
  {
    id              = "cleanup-temp"
    enabled         = true
    prefix          = "tmp/"
    expiration_days = 7
  }
]
```

### Example: Bucket with CORS

```hcl
cors_rules = [
  {
    allowed_methods = ["GET", "PUT", "POST"]
    allowed_origins = ["https://app.example.com"]
    allowed_headers = ["*"]
    expose_headers  = ["ETag"]
    max_age_seconds = 3600
  }
]
```

## Outputs

| Output | Description |
|--------|-------------|
| `bucket_id` | Bucket name |
| `bucket_arn` | Bucket ARN |
| `bucket_region` | Bucket region |
| `bucket_domain_name` | Bucket domain name |
| `bucket_regional_domain_name` | Regional domain name |
| `versioning_status` | Versioning status |
| `encryption_algorithm` | Encryption type (AES256 or aws:kms) |
| `public_access_blocked` | Whether public access is blocked |

## Security

- Public access is **blocked by default**
- Server-side encryption is **always enabled** (AES256 or KMS)
- Versioning is **enabled by default** to protect against accidental deletion
- `force_destroy` is **disabled by default** to prevent data loss

## Cleanup

```bash
terraform destroy
```
