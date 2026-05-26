output "access_cluster" {
  value = "To access the cluster, run 'aws eks --region ${var.AWS_REGION} update-kubeconfig --name ${aws_eks_cluster.wallet_cluster.name}'"
}

output "clustername" {
  value = aws_eks_cluster.wallet_cluster.name
}

output "eks_sg" {
  value = aws_security_group.wallet_eks_elb_sg.id
}

output "wallet_private_subnet_ids" {
  description = "List of Wallet private subnet IDs"
  value       = var.WALLET_PRIVATE_SUBNET_IDS
}
