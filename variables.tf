variable "aws_region" {
  description = "AWS region to deploy into"
  type        = string
  default     = "us-east-1"
}

variable "environment" {
  description = "Deployment environment, used in resource tags"
  type        = string
  default     = "dev"
}

variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "public_subnets" {
  description = "CIDR blocks for public subnets"
  type        = list(string)
  default = [
    "10.0.1.0/24",
    "10.0.2.0/24"
  ]
}

variable "private_subnets" {
  description = "CIDR blocks for private subnets"
  type        = list(string)
  default = [
    "10.0.101.0/24",
    "10.0.102.0/24"
  ]
}

variable "availability_zones" {
  description = "Availability zones matched by index to the subnet lists above"
  type        = list(string)
  default = [
    "us-east-1a",
    "us-east-1b"
  ]
}

variable "single_nat_gateway" {
  description = "If true, provision one shared NAT Gateway for all private subnets (cheaper). If false, provision one NAT Gateway per AZ (highly available, costs more)."
  type        = bool
  default     = true
}

variable "enable_flow_logs" {
  description = "If true, enable VPC Flow Logs to CloudWatch for traffic visibility"
  type        = bool
  default     = false
}
