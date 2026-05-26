resource "null_resource" "localeksexec" {
  provisioner "local-exec" {
    command = "chmod +x kube-settings.sh && bash kube-settings.sh ${aws_eks_cluster.wallet_cluster.name}"
  }
  depends_on = [module.eks_node_group]
}

resource "null_resource" "installingress" {
  provisioner "local-exec" {
    command = "kubectl apply -f deploy-tls-termination.yaml"
  }
  depends_on = [null_resource.localeksexec]
}

resource "null_resource" "authsettings" {
  provisioner "local-exec" {
    command = "chmod +x auth-settings.sh && bash auth-settings.sh ${var.AWS_ACCOUNT_ID} eks-${var.ENVIRONMENT}-codebuild_assume_role"
  }
  depends_on = [null_resource.installingress]
}

resource "null_resource" "container_insights_enable" {
  provisioner "local-exec" {
    command = "chmod +x container_insights_enable.sh && bash container_insights_enable.sh"
  }
  depends_on = [null_resource.authsettings]
}

resource "null_resource" "namespace_create" {
  provisioner "local-exec" {
    command = "kubectl create namespace ifx-wallet-${var.ENVIRONMENT}"
  }
  depends_on = [null_resource.authsettings]
}

resource "null_resource" "fluentbit" {
  provisioner "local-exec" {
    command = "ClusterName=kyvu-${var.ENVIRONMENT}-cluster RegionName=${var.AWS_REGION} bash container_insights_enable.sh"
  }
  depends_on = [null_resource.namespace_create]
}

resource "null_resource" "fluentbitapply" {
  provisioner "local-exec" {
    command = "kubectl apply -f https://raw.githubusercontent.com/aws-samples/amazon-cloudwatch-container-insights/latest/k8s-deployment-manifest-templates/deployment-mode/daemonset/container-insights-monitoring/fluent-bit/fluent-bit.yaml"
  }
  depends_on = [null_resource.fluentbit]
}
