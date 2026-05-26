variable "AWS_REGION" {
  description = "AWS Region for the cluster"
  type        = string
}

variable "ENVIRONMENT" {
  description = "Environment name (dev, qa, prod)"
  type        = string
}

variable "TAGS" {
  description = "Common tags map for all resources"
  type        = map(string)
}

variable "KMS_KEY" {
  description = "KMS Key ID for encrypting EBS volumes"
  type        = string
}

variable "WALLET_PRIVATE_SUBNET_IDS" {
  description = "List of Wallet private subnet IDs"
  type        = list(string)
}

variable "vpc_id" {
  description = "VPC ID where Wallet EKS will be deployed"
  type        = string
}

variable "AWS_ACCOUNT_ID" {
  type    = string
  default = "400715295056"
}
