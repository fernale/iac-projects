
variable "vpc_id" {
  description = "VPC ID where the security group will be created"
  type        = string
}

variable "sg_name" {
  description = "Security group name"
  type        = string
  default     = "ssh-access"
}

variable "ingress_cidr_blocks" {
  description = "List of CIDR blocks allowed to SSH ingress"
  type        = list(string)
  default     = ["0.0.0.0/0"]
}

variable "ingress_ipv6_cidr_blocks" {
  description = "List of IPv6 CIDR blocks allowed to SSH ingress"
  type        = list(string)
  default     = ["::/0"]
}

variable "egress_cidr_blocks" {
  description = "CIDR blocks allowed for egress"
  type        = list(string)
  default     = ["0.0.0.0/0"]
}

variable "egress_ipv6_cidr_blocks" {
  description = "IPv6 CIDR blocks allowed for egress"
  type        = list(string)
  default     = ["::/0"]
}
