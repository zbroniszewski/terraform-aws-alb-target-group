region                       = "us-east-1"
namespace                    = "eg"
stage                        = "test"
name                         = "alb-tg"
vpc_cidr_block               = "172.16.0.0/16"
vpc_availability_zones       = ["us-east-1a", "us-east-1b"]
target_group_target_type     = "ip"
target_group_ip_address_type = "ipv4"
target_group_health_check = {
  healthy_threshold   = 2
  unhealthy_threshold = 2
  timeout             = 3
  interval            = 5
  path                = "/"
  port                = "traffic-port"
  protocol            = "HTTP"
  matcher             = "200"
}
