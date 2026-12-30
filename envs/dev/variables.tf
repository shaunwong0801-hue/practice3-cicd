variable "env" {
  description = "The AWS region to deploy resources in"
  default     = "ap-southeast-1"

  validation {
    condition     = contains(["dev",  "prod"], var.env)
    error_message = "The environment must be one of 'dev',  or 'prod'."
  }
}



variable "project" {
  description = "The project name"
  default     = "practice3-cicd"
}

variable "vpc_cidr" {
  description = "The CIDR block for the VPC"

}

variable "subnet_cidrs" {
  description = "A list of CIDR blocks for the subnets"
  type        = list(string)
}

variable "region" {
  description = "The AWS region to deploy resources"
  type        = string
  default     = "ap-southeast-1"
}