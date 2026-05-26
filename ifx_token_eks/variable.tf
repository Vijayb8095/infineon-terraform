variable "vpc_id" {
  type = string
}
variable "AWS_REGION" {
  type = string
}

variable "ENVIRONMENT" {
  type = string
}

variable "TAGS" {
  type = map(string)
}

variable "KMS_KEY" {
  description = "kms_key"
  type        = string
}


variable "TOKEN_PRIVATE_SUBNET_IDS" {
  type = list(string)
}


variable "AWS_ACCOUNT_ID" {
  type    = string
  default = "400715295056"
}