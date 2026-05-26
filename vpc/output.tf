output "vpc_id" {
  description = "VPC ID"
  value       = aws_vpc.vpc.id
}

output "public_subnet_1_id" {
  description = "Public subnet 1 id"
  value       = aws_subnet.public_subnet_1.id
}

output "public_subnet_2_id" {
  description = "Public subnet 2 id"
  value       = aws_subnet.public_subnet_2.id
}

output "token_private_subnet_1_id" {
  value = aws_subnet.token_private_subnet_1.id
}

output "token_private_subnet_2_id" {
  value = aws_subnet.token_private_subnet_2.id
}

output "token_private_subnet_ids" {
  description = "List of token private subnet IDs"
  value       = [
    aws_subnet.token_private_subnet_1.id,
    aws_subnet.token_private_subnet_2.id
  ]
}

output "wallet_private_subnet_ids" {
  description = "List of token private subnet IDs"
  value       = [
    aws_subnet.wallet_private_subnet_1.id,
    aws_subnet.wallet_private_subnet_2.id
  ]
}

output "wallet_private_subnet_1_id" {
  value = aws_subnet.wallet_private_subnet_1.id
}

output "wallet_private_subnet_2_id" {
  value = aws_subnet.wallet_private_subnet_2.id
}
