
variable "aws_region" {
  description = "AWS region to create the bucket in"
  type        = string
  default     = "ap-south-1"
}

variable "bucket_name" {
  description = "sowmiya-terraform-bucket"
  type        = string
}

variable "environment" {
  description = "Environment name (e.g., dev, prod)"
  type        = string
  default     = "dev"
}

variable "versioning_status" {
  description = "Enable or suspend versioning"
  type        = string
  default     = "Enabled"
}
