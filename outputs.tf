output "bucket_id" {
  description = "Name of the S3 bucket"
  value       = aws_s3_bucket.this.id
}

output "bucket_arn" {
  description = "ARN of the S3 bucket"
  value       = aws_s3_bucket.this.arn
}

output "bucket_region" {
  description = "Region of the S3 bucket"
  value       = aws_s3_bucket.this.region
}

output "bucket_domain_name" {
  description = "Domain name of the S3 bucket"
  value       = aws_s3_bucket.this.bucket_domain_name
}

output "bucket_regional_domain_name" {
  description = "Regional domain name of the S3 bucket"
  value       = aws_s3_bucket.this.bucket_regional_domain_name
}

output "versioning_status" {
  description = "Versioning status of the bucket"
  value       = var.versioning_enabled ? "Enabled" : "Suspended"
}

output "encryption_algorithm" {
  description = "Server-side encryption algorithm"
  value       = var.kms_key_arn != "" ? "aws:kms" : "AES256"
}

output "public_access_blocked" {
  description = "Whether public access is blocked"
  value       = var.block_public_access
}
