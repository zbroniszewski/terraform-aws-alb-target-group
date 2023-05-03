variable "vpc_id" {
  description = "The ID of the VPC for the target group."
  type        = string
}

variable "port" {
  description = "The port for the target group."
  type        = number
  default     = 80
}

variable "protocol" {
  description = "The protocol for the default target group (HTTP or HTTPS)."
  type        = string
  default     = "HTTP"
  validation {
    condition     = contains(["HTTP", "HTTPS"], var.protocol)
    error_message = "Invalid target group protocol. Expected one of: [`HTTP`, `HTTPS`]."
  }
}

variable "protocol_version" {
  description = "The protocol version for the default target group HTTP1 or HTTP2 or GRPC."
  type        = string
  default     = "HTTP1"
  validation {
    condition     = contains(["HTTP1", "HTTP2", "GRPC"], var.protocol_version)
    error_message = "Invalid target group protocol version. Expected one of: [`HTTP1`, `HTTP2`, `GRPC`]."
  }
}

variable "name_max_length" {
  description = "The max length of characters for the target group name."
  type        = number
  default     = 32
}

variable "target_type" {
  description = "The type (`instance`, `ip` or `lambda`) of targets that can be registered with the target group."
  type        = string
  default     = "ip"
  validation {
    condition     = contains(["instance", "ip", "lambda"], var.target_type)
    error_message = "Invalid target group target type. Expected one of: [`instance`, `ip`, `lambda`]."
  }
}

variable "ip_address_type" {
  description = "The type of IP addresses used for this target group. The possible values are ipv4 and ipv6."
  type        = string
  default     = null
  validation {
    condition     = contains(["ipv4", "ipv6"], var.ip_address_type)
    error_message = "Invalid target group IP address type. Expected one of: [`ipv4`, `ipv6`]."
  }
}

variable "load_balancing_algorithm_type" {
  description = "The load balancing algorithm used by the target group."
  type        = string
  default     = "round_robin"
  validation {
    condition     = contains(["round_robin", "least_outstanding_requests"], var.load_balancing_algorithm_type)
    error_message = "Invalid target group load balancing algorithm type. Expected one of: [`round_robin`, `least_outstanding_requests`]."
  }
}

variable "additional_tags" {
  description = "The additional tags to apply to the target group."
  type        = map(string)
  default     = {}
}

variable "deregistration_delay" {
  description = "The amount of time to wait in seconds before changing the state of a deregistering target to unused."
  type        = number
  default     = 15
}

variable "slow_start" {
  description = <<EOF
    The amount of time (30-900 seconds) until a healthy target receives its full share of requests
    from the load balancer. 0 to disable.
  EOF
  type        = number
  default     = null
}

variable "health_check" {
  description = <<EOF
    The health check settings for the target group. See the `aws_lb_target_group` resource
    for details. If not specified, the default health check settings of the target group
    will be used.
  EOF
  type = object({
    enabled             = optional(bool, true)
    protocol            = optional(string)
    path                = optional(string, "/")
    port                = optional(string)
    timeout             = optional(number)
    healthy_threshold   = optional(number)
    unhealthy_threshold = optional(number)
    interval            = optional(number)
    matcher             = optional(string, "200")
  })
  default = null
}

variable "stickiness" {
  description = "Target group sticky configuration."
  type = object({
    enabled         = optional(bool, true)
    type            = optional(string, "lb_cookie")
    cookie_duration = optional(number)
    cookie_name     = optional(string)
  })
  default = null
}
