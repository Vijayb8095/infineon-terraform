variable "AWS_REGION" {
  type = any
}
variable "ENVIRONMENT" {
  type = string

}
variable "TAGS" {
  type = map(string)
}

variable "vpc_id" {
  type = string
}

variable "public_subnet1" {
  type = string
}

variable "BASTION_AMI" {
  type    = string
  default = "ami-05ffe3c48a9991133"
}
variable "BASTION_INSTANCE_TYPE" {
  type    = string
  default = "t2.micro"
}
variable "KEY_NAME" {
  type    = string
  default = "ifx-key"
}
