variable "ENVIRONMENT" {
  type = string

}
variable "AWS_REGION" {
  type = any
}

variable "tags" {
  type = map(string)
}