output "vpc_id" {
  description = "Existing CI VPC ID"
  value       = data.aws_vpc.ci.id
}

output "public_subnet_id" {
  description = "Public subnet used by the NAT Gateway"
  value       = data.aws_subnet.public.id
}

output "private_subnet_id" {
  description = "Private subnet used by Jenkins servers"
  value       = data.aws_subnet.private.id
}

output "private_route_table_id" {
  description = "Private route table ID"
  value       = data.aws_route_table.private.id
}

output "nat_gateway_enabled" {
  description = "Configured NAT Gateway enablement flag"
  value       = var.enable_nat_gateway
}

output "nat_gateway_id" {
  description = "NAT Gateway ID when enabled"
  value       = one(aws_nat_gateway.nat[*].id)
}

output "nat_public_ip" {
  description = "Public Elastic IP address when NAT is enabled"
  value       = one(aws_eip.nat[*].public_ip)
}

output "nat_eip_allocation_id" {
  description = "Elastic IP allocation ID when NAT is enabled"
  value       = one(aws_eip.nat[*].id)
}