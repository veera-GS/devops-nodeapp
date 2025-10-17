variable "aws_region" {
  type    = string
  default = "ap-south-1" # Mumbai; change as required
}

variable "aws_access_key" {
  type    = string
  default = "" # leave empty to use env ~/.aws/credentials
  sensitive = true
}

variable "aws_secret_key" {
  type    = string
  default = ""
  sensitive = true
}

variable "cluster_name" {
  type    = string
  default = "hello-eks-fargate"
}

variable "vpc_cidr" {
  type    = string
  default = "10.0.0.0/16"
}
