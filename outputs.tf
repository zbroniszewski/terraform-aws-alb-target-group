output "id" {
  description = "The ID of the target group."
  value       = aws_lb_target_group.default[0].id
}

output "arn" {
  description = "The ARN of the target group."
  value       = aws_lb_target_group.default[0].arn
}

output "name" {
  description = "The name of the target group."
  value       = aws_lb_target_group.default[0].name
}

output "target_type" {
  description = "The type (`instance`, `ip` or `lambda`) of targets that can be registered with the target group."
  value       = aws_lb_target_group.default[0].target_type
}

output "ip_address_type" {
  description = "The type of IP addresses used for this target group."
  value       = aws_lb_target_group.default[0].ip_address_type
}

output "deregistration_delay" {
  description = "The amount of time to wait in seconds before changing the state of a deregistering target to unused."
  value       = aws_lb_target_group.default[0].deregistration_delay
}

output "load_balancing_algorithm_type" {
  description = "The load balancing algorithm used by the target group."
  value       = aws_lb_target_group.default[0].load_balancing_algorithm_type
}

output "load_balancing_cross_zone_enabled" {
  description = "Whether cross-zone load balancing is enabled for the target group."
  value       = aws_lb_target_group.default[0].load_balancing_cross_zone_enabled
}

output "port" {
  description = "The port on which targets receive traffic."
  value       = aws_lb_target_group.default[0].port
}

output "protocol" {
  description = "The protocol to use for routing traffic to the targets."
  value       = aws_lb_target_group.default[0].protocol
}

output "protocol_version" {
  description = "The protocol version to use for routing traffic to the targets."
  value       = aws_lb_target_group.default[0].protocol_version
}

output "slow_start" {
  description = <<EOF
    The amount of time (30-900 seconds) to wait before changing the state of a newly
    registered target from unused to healthy.
  EOF
  value       = aws_lb_target_group.default[0].slow_start
}

output "health_check" {
  description = "The health check configuration of the target group."
  value       = aws_lb_target_group.default[0].health_check
}

output "stickiness" {
  description = "The stickiness configuration of the target group."
  value       = aws_lb_target_group.default[0].stickiness
}

output "tags_all" {
  description = "The tags applied to the target group."
  value       = aws_lb_target_group.default[0].tags_all
}
