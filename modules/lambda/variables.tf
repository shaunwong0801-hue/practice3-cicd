variable "subnet_ids" {
  description = "A list of subnet IDs"
  type        = list(string)
}

variable "project" {
  description = "The project name"
  type        = string
}

variable "env" {
  description = "The environment name"
  type        = string
}

variable "source_dir" {
  description = "Folder containing app.py"
  type        = string
}

variable "security_group_ids" {
  description = "A list of security group IDs"
  type        = list(string)
}

variable "bucket_name" {
  type = string
}

variable "photo_key" {
  type = string
}

variable "bucket_arn" {
  description = "The ARN of the S3 bucket for storing Terraform state"
  type        = string
}