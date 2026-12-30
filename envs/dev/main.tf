provider "aws" {

    region = var.region

    default_tags {
        tags = {
            Environment = var.env
            Project     = var.project
            ManagedBy   = "Terraform"
        }
    }
}

locals {
    azs = ["${var.region}a", "${var.region}b"]
}

module "vpc" {
    source = "../../modules/vpc"

    env         = var.env
    project     = var.project
    vpc_cidr    = var.vpc_cidr
    azs        = local.azs
    region     = var.region
    subnet_cidrs = var.subnet_cidrs

}

module "security" {
    source = "../../modules/security"

    env     = var.env
    project = var.project
    vpc_id = module.vpc.vpc_id
    s3_prefix_list_id = module.vpc.s3_prefix_list_id
}

module "lambda" {
    source = "../../modules/lambda"

    env     = var.env
    project = var.project
    source_dir         = "${path.root}/../../app"
    subnet_ids = module.vpc.subnet_ids
    security_group_ids = [module.security.lambda_sg_id]
    bucket_name = module.s3.bucket_name
    bucket_arn = module.s3.bucket_arn
    photo_key = "photo.jpg"
}

module "s3" {
  env     = var.env
  source  = "../../modules/s3"
  project = var.project

}