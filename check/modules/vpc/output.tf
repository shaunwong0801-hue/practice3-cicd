output "vpc_id" {
  value = aws_vpc.main.id
}

output "s3_prefix_list_id" {
  value = aws_vpc_endpoint.s3.prefix_list_id
}

output "subnet_ids" {
  value = aws_subnet.private[*].id
}