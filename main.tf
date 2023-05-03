module "label_target_group" {
  count = module.this.enabled ? 1 : 0

  source  = "cloudposse/label/null"
  version = "0.25.0"

  id_length_limit = var.name_max_length
  context         = module.this.context
}

resource "aws_lb_target_group" "default" {
  count                         = module.this.enabled ? 1 : 0
  name                          = module.label_target_group[0].id
  vpc_id                        = var.vpc_id
  port                          = var.port
  protocol                      = var.protocol
  protocol_version              = var.protocol_version
  target_type                   = var.target_type
  ip_address_type               = var.ip_address_type
  load_balancing_algorithm_type = var.load_balancing_algorithm_type
  deregistration_delay          = var.deregistration_delay
  slow_start                    = var.slow_start

  dynamic "health_check" {
    for_each = var.health_check == null ? [] : [var.health_check]
    content {
      enabled             = health_check.value.enabled
      protocol            = health_check.value.protocol != null ? health_check.value.protocol : var.protocol
      path                = health_check.value.path
      port                = health_check.value.port
      timeout             = health_check.value.timeout
      healthy_threshold   = health_check.value.healthy_threshold
      unhealthy_threshold = health_check.value.unhealthy_threshold
      interval            = health_check.value.interval
      matcher             = health_check.value.matcher
    }
  }

  dynamic "stickiness" {
    for_each = var.stickiness == null ? [] : [var.stickiness]
    content {
      enabled         = var.protocol == "TCP" ? false : stickiness.value.enabled
      type            = "lb_cookie"
      cookie_duration = stickiness.value.cookie_duration
      cookie_name     = stickiness.value.cookie_name
    }
  }

  lifecycle {
    create_before_destroy = true
  }

  tags = merge(
    module.label_target_group[0].tags,
    var.additional_tags
  )
}
