variable "vpc_cidr_block" {
  description = "CIDR block for the VPC"
  type        = string
}

variable "vpc_name" {
  description = "Name tag for the VPC"
  type        = string
}

variable "availability_zones" {
  description = "List of availability zones"
  type        = list(string)
}

variable "public_subnet_cidrs" {
  description = "List of CIDR blocks for public subnets"
  type        = list(string)
}

variable "private_subnet_cidrs" {
  description = "List of CIDR blocks for private subnets"
  type        = list(string)
}


variable "create_ssm_vpc_endpoints" {
  description = "Whether to create SSM VPC interface endpoints"
  type        = bool
  default     = false
}

variable "ssm_vpc_endpoint_sg_id" {
  description = "SG ID to attach to VPC endpoints"
  type        = string
  default     = ""
}

variable "region" {
  description = "AWS region"
  type        = string
}


