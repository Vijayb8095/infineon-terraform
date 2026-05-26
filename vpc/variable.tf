variable "AWS_REGION" {
  type = string
}

variable "ENVIRONMENT" {
  type = string
}

variable "TAGS" {
  type = map(string)
}

variable "VPC" {
  type = object({
    role             = string
    cidr             = string
    instance_tenancy = string
    dns_support      = bool
    dns_hostname     = bool
    classiclink      = bool
  })
  default = {
    role             = "ifx-vpc"
    cidr             = "172.20.0.0/16"
    instance_tenancy = "default"
    dns_support      = true
    dns_hostname     = true
    classiclink      = false
  }
}

variable "PUBLIC_SUBNET_1" {
  type = object({
    role       = string
    cidr_block = string
    mpiol      = bool
  })
  default = {
    role       = "ifx-public-subnet"
    cidr_block = "172.20.1.0/24"
    mpiol      = true
  }
}

variable "PUBLIC_SUBNET_2" {
  type = object({
    role       = string
    cidr_block = string
    mpiol      = bool
  })
  default = {
    role       = "ifx-public-subnet"
    cidr_block = "172.20.2.0/24"
    mpiol      = true
  }
}

variable "TOKEN_PRIVATE_SUBNET_1" {
  type = object({
    role       = string
    cidr_block = string
    mpiol      = bool
  })
  default = {
    role       = "ifx-token-private-subnet"
    cidr_block = "172.20.5.0/24"
    mpiol      = false
  }
}

variable "TOKEN_PRIVATE_SUBNET_2" {
  type = object({
    role       = string
    cidr_block = string
    mpiol      = bool
  })
  default = {
    role       = "ifx-token-private-subnet"
    cidr_block = "172.20.6.0/24"
    mpiol      = false
  }
}

variable "WALLET_PRIVATE_SUBNET_1" {
  type = object({
    role       = string
    cidr_block = string
    mpiol      = bool
  })
  default = {
    role       = "ifx-wallet-private-subnet"
    cidr_block = "172.20.7.0/24"
    mpiol      = false
  }
}

variable "WALLET_PRIVATE_SUBNET_2" {
  type = object({
    role       = string
    cidr_block = string
    mpiol      = bool
  })
  default = {
    role       = "ifx-wallet-private-subnet"
    cidr_block = "172.20.8.0/24"
    mpiol      = false
  }
}
