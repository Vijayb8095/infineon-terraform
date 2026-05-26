##############################
# EKS Security Group
##############################
resource "aws_security_group" "eks_elb_sg" {
  name   = "eks_elb_sg"
  vpc_id = var.vpc_id

  tags = {
    Name        = format("%s-%s", "ifx-token-eks", var.ENVIRONMENT)
    role        = "eks-elb-sg"
    Creator     = var.TAGS["creator"]
    Project     = var.TAGS["project"]
    Environment = var.ENVIRONMENT
  }

  lifecycle {
    ignore_changes = [ingress]
  }

  ingress {
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

##############################
# EKS Cluster
##############################
resource "aws_eks_cluster" "token_cluster" {
  name                      = "ifx-token-${var.ENVIRONMENT}-cluster"
  role_arn                  = aws_iam_role.cluster.arn
  version                   = "1.19"
  enabled_cluster_log_types = []

  vpc_config {
    subnet_ids              = var.TOKEN_PRIVATE_SUBNET_IDS
    security_group_ids      = [aws_security_group.eks_elb_sg.id]
    endpoint_private_access = true
    endpoint_public_access  = true
  }
}

##############################
# IAM Role for EKS Cluster
##############################
resource "aws_iam_role" "cluster" {
  name = "ifx-token-cluster-role"

  assume_role_policy = <<POLICY
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Effect": "Allow",
      "Principal": {
        "Service": "eks.amazonaws.com"
      },
      "Action": "sts:AssumeRole"
    }
  ]
}
POLICY
}

resource "aws_iam_role_policy_attachment" "cluster_AmazonEKSClusterPolicy" {
  policy_arn = "arn:aws:iam::aws:policy/AmazonEKSClusterPolicy"
  role       = aws_iam_role.cluster.name
}

resource "aws_iam_role_policy_attachment" "cluster_AmazonEKSServicePolicy" {
  policy_arn = "arn:aws:iam::aws:policy/AmazonEKSServicePolicy"
  role       = aws_iam_role.cluster.name
}

resource "aws_iam_role_policy_attachment" "cluster_CloudWatchFullAccess" {
  policy_arn = "arn:aws:iam::aws:policy/CloudWatchFullAccess"
  role       = aws_iam_role.cluster.name
}

##############################
# Launch Template
##############################
resource "aws_launch_template" "cluster" {
  image_id               = "ami-006de5ad03493c581"
  instance_type          = "t3.medium"
  name                   = "ifx-token-${var.ENVIRONMENT}-launch-template"
  update_default_version = true

  key_name = "ifx-token-${var.ENVIRONMENT}"

  block_device_mappings {
    device_name = "/dev/xvda"
    ebs {
      volume_size = 30
      encrypted   = true
      kms_key_id  = var.KMS_KEY
    }
  }

  tag_specifications {
    resource_type = "instance"

    tags = {
      Name        = format("%s-%s", "ifx-token", var.ENVIRONMENT)
      role        = "eks"
      Creator     = var.TAGS["creator"]
      Project     = var.TAGS["project"]
      Environment = var.ENVIRONMENT
    }
  }

  user_data = base64encode(templatefile("userdata.tpl", {
    CLUSTER_NAME   = aws_eks_cluster.token_cluster.name
    B64_CLUSTER_CA = aws_eks_cluster.token_cluster.certificate_authority[0].data
    API_SERVER_URL = aws_eks_cluster.token_cluster.endpoint
  }))
}

data "aws_launch_template" "cluster" {
  name = aws_launch_template.cluster.name
  depends_on = [aws_launch_template.cluster]
}

##############################
# Node Group
##############################
module "eks_node_group" {
  source      = "umotif-public/eks-node-group/aws"
  version     = "3.1.0"

  cluster_name = aws_eks_cluster.token_cluster.id
  subnet_ids   = var.TOKEN_PRIVATE_SUBNET_IDS

  desired_size = 2
  min_size     = 2
  max_size     = 2

  launch_template = {
    id      = data.aws_launch_template.cluster.id
    version = data.aws_launch_template.cluster.latest_version
  }

  kubernetes_labels = {
    lifecycle = "OnDemand"
  }

  tags = {
    Name        = format("%s-%s", "ifx-token", var.ENVIRONMENT)
    role        = "eks"
    Creator     = var.TAGS["creator"]
    Project     = var.TAGS["project"]
    Environment = var.ENVIRONMENT
  }

  depends_on = [data.aws_launch_template.cluster]
}

