resource "aws_vpc" "main" {
    cidr_block = var.vpc_cidr
    enable_dns_support   = true
    enable_dns_hostnames = true

    tags = {
        Name        = "${var.project}-${var.env}-vpc"
        Environment = var.env
        Project     = var.project
        ManagedBy   = "Terraform"
    }
}

resource "aws_subnet" "private" {
    count = length(var.subnet_cidrs)

    vpc_id            = aws_vpc.main.id
    cidr_block        = var.subnet_cidrs[count.index]
    availability_zone = var.azs[count.index]

    tags = {
        Name        = "${var.project}-${var.env}-subnet-${count.index + 1}"
        Environment = var.env
        Project     = var.project
        ManagedBy   = "Terraform"
    }
}

resource "aws_route_table" "private" {
    vpc_id = aws_vpc.main.id

    tags = {
        Name        = "${var.project}-${var.env}-private-rt"
        Environment = var.env
        Project     = var.project
        ManagedBy   = "Terraform"
    }
}

resource "aws_route_table_association" "private" {
    count          = length(var.subnet_cidrs)
    subnet_id      = aws_subnet.private[count.index].id
    route_table_id = aws_route_table.private.id
}

resource "aws_vpc_endpoint" "s3" {
    vpc_id            = aws_vpc.main.id
    service_name      = "com.amazonaws.${var.region}.s3"
    route_table_ids   = [aws_route_table.private.id]
    vpc_endpoint_type = "Gateway"

    tags = {
        Name        = "${var.project}-${var.env}-s3-endpoint"
        Environment = var.env
        Project     = var.project
        ManagedBy   = "Terraform"
    }
}