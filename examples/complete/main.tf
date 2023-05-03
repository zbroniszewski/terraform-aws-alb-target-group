provider "aws" {
  region = var.region
}

module "label_default" {
  source  = "cloudposse/label/null"
  version = "0.25.0"

  label_order = ["namespace", "stage", "name", "attributes", "environment"]

  context = module.this.context
}

module "vpc" {
  source  = "cloudposse/vpc/aws"
  version = "2.0.0"

  ipv4_primary_cidr_block          = var.vpc_cidr_block
  internet_gateway_enabled         = false
  assign_generated_ipv6_cidr_block = false
  dns_hostnames_enabled            = false
  dns_support_enabled              = false
  default_security_group_deny_all  = false
  default_route_table_no_routes    = false
  default_network_acl_deny_all     = false

  context = module.label_default.context
}

module "subnets" {
  source  = "cloudposse/dynamic-subnets/aws"
  version = "2.1.0"

  vpc_id                                  = module.vpc.vpc_id
  availability_zones                      = var.vpc_availability_zones
  nat_gateway_enabled                     = false
  map_public_ip_on_launch                 = false
  ipv4_private_instance_hostname_type     = "ip-name"
  ipv4_private_instance_hostnames_enabled = false
  private_open_network_acl_enabled        = true
  public_open_network_acl_enabled         = true
  private_route_table_enabled             = true
  public_subnets_enabled                  = true

  context = module.label_default.context
}

module "alb_target_group" {
  source = "../.."

  vpc_id                        = module.vpc.vpc_id
  target_type                   = try(var.target_group_target_type, "instance")
  ip_address_type               = try(var.target_group_ip_address_type, null)
  protocol                      = "HTTP"
  protocol_version              = "HTTP1"
  port                          = 80
  load_balancing_algorithm_type = "round_robin"
  deregistration_delay          = 300
  slow_start                    = 0
  health_check                  = try(var.target_group_health_check, null)
  stickiness                    = null

  context = module.label_default.context
}
