resource "aws_db_subnet_group" "rds_subnet_group" {
  name       = "${var.ENVIRONMENT}-rds-subnet-group"
  #subnet_ids = [var.private_subnet_id]
  subnet_ids = var.wallet_private_subnet_ids

  tags = {
    Name        = "${var.ENVIRONMENT}-rds-subnet-group"
    Environment = var.ENVIRONMENT
  }
}

resource "aws_db_instance" "rds_instance" {
  allocated_storage    = 20
  engine               = "postgres"
  engine_version       = "16.9"
  instance_class       = "db.m4.large"
  identifier           = "${var.ENVIRONMENT}-rds"
  username             = var.db_username
  password             = var.db_password
 # db_name              = var.db_name
  db_subnet_group_name = aws_db_subnet_group.rds_subnet_group.name
  skip_final_snapshot  = true
  publicly_accessible  = false
  multi_az             = false
  vpc_security_group_ids = [aws_security_group.rds_sg.id]

  tags = {
    Name        = "${var.ENVIRONMENT}-rds-wallet"
    Environment = var.ENVIRONMENT
  }
}

resource "aws_security_group" "rds_sg" {
  name        = "${var.ENVIRONMENT}-rds-sg"
  description = "Allow DB access"
  vpc_id      = var.vpc_id

  ingress {
    from_port   = 5432
    to_port     = 5432
    protocol    = "tcp"
    cidr_blocks = var.allowed_cidrs
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name        = "${var.ENVIRONMENT}-rds-sg"
    Environment = var.ENVIRONMENT
  }
}


