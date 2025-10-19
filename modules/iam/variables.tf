variable "role_name" {
  description = "Name of IAM role for EC2 to assume"
  type        = string
  default     = "ec2_ssm_role"
}

variable "instance_profile_name" {
  description = "Name of IAM instance profile"
  type        = string
  default     = "ssm_instance_profile"
}
