output "vpc_id" {
  description = "The ID of the VPC for the target group."
  value       = module.vpc.vpc_id
}

output "vpc_cidr" {
  description = "The CIDR block of the VPC for the target group."
  value       = module.vpc.vpc_cidr_block
}

output "id" {
  description = "The ID of the target group."
  value       = module.alb_target_group.id
}

output "arn" {
  description = "The ARN of the target group."
  value       = module.alb_target_group.arn
}

output "name" {
  description = "The name of the target group."
  value       = module.alb_target_group.name
}

output "target_type" {
  description = "The type (`instance`, `ip` or `lambda`) of targets that can be registered with the target group."
  value       = module.alb_target_group.target_type
}

output "ip_address_type" {
  description = "The type of IP addresses used for this target group."
  value       = module.alb_target_group.ip_address_type
}

output "deregistration_delay" {
  description = "The amount of time to wait in seconds before changing the state of a deregistering target to unused."
  value       = module.alb_target_group.deregistration_delay
}

output "load_balancing_algorithm_type" {
  description = "The load balancing algorithm used by the target group."
  value       = module.alb_target_group.load_balancing_algorithm_type
}

output "load_balancing_cross_zone_enabled" {
  description = "Whether cross-zone load balancing is enabled for the target group."
  value       = module.alb_target_group.load_balancing_cross_zone_enabled
}

output "port" {
  description = "The port on which targets receive traffic."
  value       = module.alb_target_group.port
}

output "protocol" {
  description = "The protocol to use for routing traffic to the targets."
  value       = module.alb_target_group.protocol
}

output "protocol_version" {
  description = "The protocol version to use for routing traffic to the targets."
  value       = module.alb_target_group.protocol_version
}

output "slow_start" {
  description = <<EOF
    The amount of time (30-900 seconds) to wait before changing the state of a newly
    registered target from unused to healthy.
  EOF
  value       = module.alb_target_group.slow_start
}

output "health_check" {
  description = "The health check configuration of the target group."
  value       = module.alb_target_group.health_check
}

output "stickiness" {
  description = "The stickiness configuration of the target group."
  value       = module.alb_target_group.stickiness
}

output "tags" {
  description = "The tags applied to the target group."
  value       = module.alb_target_group.tags_all
}

output "private_subnet_cidrs" {
  description = "The CIDR blocks of the private subnets for the target group."
  value       = module.subnets.private_subnet_cidrs
}

output "public_subnet_cidrs" {
  description = "The CIDR blocks of the public subnets for the target group."
  value       = module.subnets.public_subnet_cidrs
}
