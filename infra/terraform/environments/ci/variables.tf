
variable "project_name" {
  description = "Name of the MedCloud project"
  type        = string
  default     = "MedCloud"
}

variable "environment" {
  description = "Infrastructure environment"
  type        = string
  default     = "ci"
}

variable "aws_region" {
  description = "AWS region for CI infrastructure"
  type        = string
  default     = "ap-south-1"
}

variable "enable_nat_gateway" {
  description = "Enable outbound internet access for CI servers"
  type        = bool
}
variable "vpc_id" {
  description = "Existing VPC ID"
  type        = string
}
variable "public_subnet_id" {
  description = "Public subnet ID nat gateway"
  type        = string
}
variable "private_subnet_id" {
  description = "Private  subnet hosting  Jenkins controller and agent"
  type        = string
}
variable "private_route_table_id" {
  description = "Private route table"
  type        = string
}
variable "internet_gateway_id" {
  description = "internet gateway ID Existing"
  type        = string
}
