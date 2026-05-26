variable "AWS_REGION" {
  type = any
}

variable "ENVIRONMENT" {
  type = string

}
variable "tags" {
  type = map(string)
}

variable "bucket_name" {}

variable "acl" {}

variable "vpc_id" {
  description = "VPC ID for RDS security group"
  type        = string
}


variable "token_private_subnet_ids" {
  description = "List of private subnet IDs for RDS"
  type        = list(string)
}


variable "db_username" {
  default = "admin"
}

variable "db_password" {
  default = "P@ssword123!" # change this securely in real use
}

variable "db_name" {
  default = "tokendb"
}

variable "allowed_cidrs" {
  type    = list(string)
  default = ["0.0.0.0/0"] # adjust based on where you want to allow access
}


