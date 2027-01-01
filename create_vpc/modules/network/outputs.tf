output "vpc_id" {
  description = "VPC ID"
  value       = aws_vpc.main.id
}

locals {
  subnets = [for sn in aws_subnet.public : sn.id]
}

output "subnet_ids" {
  description = "Subnet IDs"
  value       = local.subnets
}
