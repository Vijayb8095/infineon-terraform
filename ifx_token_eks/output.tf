output "access_cluster" {
  value = "To access the cluster, run 'aws eks --region ${var.AWS_REGION} update-kubeconfig --name ${aws_eks_cluster.token_cluster.name}'"
}

output "clustername" {
  value = aws_eks_cluster.token_cluster.name
}

output "eks_sg" {
  value = aws_security_group.eks_elb_sg.id
}
