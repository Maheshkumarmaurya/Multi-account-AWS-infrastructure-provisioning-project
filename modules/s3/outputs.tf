output "bucket_ids" {
  description = "Map of bucket names"
  value       = { for k, bucket in aws_s3_bucket.this : k => bucket.id }
}

output "bucket_arns" {
  description = "Map of S3 bucket ARNs"
  value       = { for k, bucket in aws_s3_bucket.this : k => bucket.arn }
}
