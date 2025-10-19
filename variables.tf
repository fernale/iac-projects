variable "region_name" {
  description = "Aws region"
  type        = string
  default     = "us-east-2"
}

variable "profile" {
  description = "aws cli profile name"
  type        = string
  default     = "default"
}

variable "instance_type" {
  description = "The EC2 instance's type."
  type        = string
  default     = "t2.micro"
}
