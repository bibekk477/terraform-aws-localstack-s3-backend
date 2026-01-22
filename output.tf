#data that Terraform prints after terraform apply and that can be shared with users or other Terraform configurations.
output "instance_ids" {
  description = "IDs of created EC2 instances"
  value       = aws_instance.web[*].id
}

output "instance_arn" {
  description = "ARNs of created EC2 instances"
  value       = aws_instance.web[*].arn
}

# output "state_bucket_name" {
#   description = "Name of the S3 bucket for Terraform state"
#   value       = try(aws_s3_bucket.terraform_state-dev[0].id, "Using backend S3 bucket")
# }
