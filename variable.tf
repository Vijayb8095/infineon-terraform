variable "AWS_REGION" {
  type    = string
  default = "us-east-2"
}

variable "AWS_ACCESS_KEY" {
  type        = string
  description = "AWS access key"
  sensitive   = true
}

variable "AWS_SECRET_KEY" {
  type        = string
  description = "AWS secret key"
  sensitive   = true
}

variable "ENVIRONMENT" {
  type    = string
  default = "prod"
}

variable "token_db_name" {
  type    = string
  default = "ifx-db"
}


variable "token_db_username" {
  type    = string
  default = "ifx_prod_app_user"
}

variable "token_db_password" {
  type    = string
  default = "ifx!$@123"
}

variable "wallet_db_name" {
  type    = string
  default = "ifx-db"
}


variable "wallet_db_username" {
  type    = string
  default = "ifx_prod_app_user"
}

variable "wallet_db_password" {
  type    = string
  default = "ifx!$@123"
}

variable "bucket_name" {
  default = "prod-ifx"
}

variable "acl" {
  type    = string
  default = "private"
}

variable "TAGS" {
  type = any
  default = {
    creator = "ifx"
    project = "ifx"
  }
}

variable "KMS_KEY" {
  description = "kms_key"
  type        = string
}

