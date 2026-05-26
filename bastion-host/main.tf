##############################
# Security Group for Bastion
##############################
resource "aws_security_group" "ifx_bastion_host_sg" {
  name        = format("%s-%s-%s", "ifx", var.ENVIRONMENT, "bastion-sg")
  description = "Security group for ifx Bastion host"
  vpc_id      = var.vpc_id

  ingress {
    description = "SSH"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]  # SSH from anywhere
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name        = format("%s-%s-%s", "ifx", var.ENVIRONMENT, "bastion-sg")
    Creator     = var.TAGS["creator"]
    Project     = var.TAGS["project"]
    Environment = var.ENVIRONMENT
  }
}

##############################
# Bastion EC2 Instance
##############################
resource "aws_instance" "ifx_bastion_host" {
  ami                         = var.BASTION_AMI
  instance_type               = var.BASTION_INSTANCE_TYPE
  subnet_id                   = var.public_subnet1
  vpc_security_group_ids      = [aws_security_group.ifx_bastion_host_sg.id]
  associate_public_ip_address = true
  key_name                    = var.KEY_NAME

  tags = {
    Name        = format("%s-%s-%s", "ifx", var.ENVIRONMENT, "bastion")
    Creator     = var.TAGS["creator"]
    Project     = var.TAGS["project"]
    Environment = var.ENVIRONMENT
  }
}

##############################
# Elastic IP
##############################
resource "aws_eip" "bastion_eip" {
  instance = aws_instance.ifx_bastion_host.id

  tags = {
    Name        = format("%s-%s-%s", "ifx", var.ENVIRONMENT, "bastion-eip")
    Creator     = var.TAGS["creator"]
    Project     = var.TAGS["project"]
    Environment = var.ENVIRONMENT
  }
}
