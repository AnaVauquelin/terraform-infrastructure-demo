output "bucket_name" {
  description = "Name of the S3 artifacts bucket"
  value       = aws_s3_bucket.artifacts.id
}

output "security_group_id" {
  description = "ID of the application security group"
  value       = aws_security_group.app.id
}
