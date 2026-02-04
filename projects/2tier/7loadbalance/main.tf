# #create target group for tier2 public instances
# resource "aws_lb_target_group" "tier2_public_tg" {
#   name     = "tier2-public-tg"
#   port     = 80
#   protocol = "HTTP"
#   vpc_id   = var.tier2_vpc





# #create load balancer for tier2 public instances
# resource "aws_lb" "tier2_public_lb" {
#   name               = "tier2-public-lb"
#   internal           = false
#   load_balancer_type = "application"
#   security_groups    = [module.security_group.tier2_public_sg]
#   subnets            = [var.public_subnet, var.public_subnet2]
# }
