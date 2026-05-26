##############################
# Configure kubeconfig locally
##############################
resource "null_resource" "localeksexec" {
  provisioner "local-exec" {
    command = "chmod +x kube-settings.sh && bash kube-settings.sh ${aws_eks_cluster.token_cluster.name}}"
  }

  depends_on = [module.eks_node_group]
}

##############################
# Deploy NGINX Ingress
##############################
# resource "null_resource" "installingress" {
#   provisioner "local-exec" {
#     command = "kubectl apply -f deploy-tls-termination.yaml"
#   }

#   depends_on = [null_resource.localeksexec]
# }

##############################
# Auth Settings (custom script)
##############################
resource "null_resource" "authsettings" {
  provisioner "local-exec" {
    command = "chmod +x auth-settings.sh && bash auth-settings.sh ${var.AWS_ACCOUNT_ID} eks-${var.ENVIRONMENT}-codebuild_assume_role"
  }

  depends_on = [null_resource.localeksexec]
}

##############################
# Enable Container Insights
##############################
resource "null_resource" "container_insights_enable" {
  provisioner "local-exec" {
    command = "chmod +x container_insights_enable.sh && bash container_insights_enable.sh"
  }

  depends_on = [null_resource.authsettings]
}

##############################
# Create Namespace
##############################
resource "null_resource" "namespace_create" {
  provisioner "local-exec" {
    command = "kubectl create namespace ifx-token-${var.ENVIRONMENT}"
  }

  depends_on = [null_resource.authsettings]
}

resource "null_resource" "fluentbit" {
  provisioner "local-exec" {
    command = "ClusterName=kyvu-${var.ENVIRONMENT}-cluster RegionName=${var.AWS_REGION} bash container_insights_enable.sh"
  }
  depends_on = [null_resource.namespace_create]
}


##############################
# Deploy Fluent Bit for CloudWatch
##############################
resource "null_resource" "fluentbitapply" {
  provisioner "local-exec" {
    command = "kubectl apply -f https://raw.githubusercontent.com/aws-samples/amazon-cloudwatch-container-insights/latest/k8s-deployment-manifest-templates/deployment-mode/daemonset/container-insights-monitoring/fluent-bit/fluent-bit.yaml"
  }

  depends_on = [null_resource.fluentbit]
}
