variable "name" {
  description = "Name of the load balancer"
  type        = string
}

variable "internal" {
  description = "is internal?"
  type        = bool
  default     = true
}

variable "load_balancer_type" {
  description = "ALB or NLB, e.g. application"
  type        = string
  default     = "application"
}

variable "security_group_ids" {
  description = "List of security group IDs to assign to LB"
  type        = list(string)
}

variable "subnet_ids" {
  description = "Subnets in which to deploy the LB"
  type        = list(string)
}

variable "vpc_id" {
  description = "VPC ID"
  type        = string
}

variable "target_port" {
  description = "Port on backend "
  type        = number
  default     = 80
}

variable "target_protocol" {
  description = "Protocol on backend targets"
  type        = string
  default     = "HTTP"
}

variable "health_check_path" {
  description = "Health check path"
  type        = string
  default     = "/"
}

variable "health_check_protocol" {
  description = "Health check protocol"
  type        = string
  default     = "HTTP"
}

variable "health_check_matcher" {
  description = "Health check matcher"
  type        = string
  default     = "200"
}

variable "health_check_interval" {
  description = "Health check interval seconds"
  type        = number
  default     = 30
}

variable "health_check_timeout" {
  description = "Health check timeout seconds"
  type        = number
  default     = 5
}

variable "health_check_healthy_threshold" {
  description = "Health check healthy threshold"
  type        = number
  default     = 5
}

variable "health_check_unhealthy_threshold" {
  description = "Health check unhealthy threshold"
  type        = number
  default     = 2
}

variable "listener_port" {
  description = "Listener port"
  type        = number
  default     = 80
}

variable "listener_protocol" {
  description = "Listener protocol"
  type        = string
  default     = "HTTP"
}

variable "enable_deletion_protection" {
  description = "Enable deletion protection for the load balancer"
  type        = bool
  default     = false
}

variable "idle_timeout" {
  description = "Idle timeout for the load balancer"
  type        = number
  default     = 60
}

variable "enable_http2" {
  description = "Enable HTTP2 for the load balancer"
  type        = bool
  default     = true
}

variable "tags" {
  description = "Tags to attach to the LB"
  type        = map(string)
  default     = {}
}
