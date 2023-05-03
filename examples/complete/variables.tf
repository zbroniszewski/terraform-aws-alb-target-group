variable "region" {
  description = "The region where resources will be deployed."
  type        = string
}

variable "vpc_availability_zones" {
  description = "A list of availability zones in the region."
  type        = list(string)
}

variable "vpc_cidr_block" {
  description = "The CIDR block for the VPC."
  type        = string
}

variable "target_group_target_type" {
  description = "The type (`instance`, `ip` or `lambda`) of targets that can be registered with the target group."
  type        = string
  default     = "instance"
}

variable "target_group_ip_address_type" {
  description = "The type of IP addresses used for this target group."
  type        = string
  default     = "ipv4"
}

variable "target_group_health_check" {
  description = "The health check configuration of the target group."
  type = object({
    healthy_threshold   = number
    unhealthy_threshold = number
    timeout             = number
    interval            = number
    path                = string
    port                = string
    protocol            = string
    matcher             = string
  })
  default = null
}
