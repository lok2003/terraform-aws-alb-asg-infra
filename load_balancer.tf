resource "aws_security_group" "alb_sg" {
  name   = "alb-sg"
  vpc_id = aws_vpc.my_vpc.id
  ingress {
    from_port   = var.alb_sg.from_port
    to_port     = var.alb_sg.to_port
    cidr_blocks = [var.alb_sg.cidr_blocks]
    protocol    = var.alb_sg.ip_protocol
  }
  egress {
    from_port   = 0
    to_port     = 0
    cidr_blocks = ["0.0.0.0/0"]
    protocol    = "-1"
  }
}

resource "aws_vpc_security_group_ingress_rule" "alb_to_ec2" {
  security_group_id            = aws_security_group.my_sg1.id
  referenced_security_group_id = aws_security_group.alb_sg.id
  ip_protocol                  = "tcp"
  from_port                    = 80
  to_port                      = 80
}

resource "aws_lb" "alb" {
  name               = "my-load-balancer"
  load_balancer_type = "application"
  security_groups    = [aws_security_group.alb_sg.id]
  internal           = false
  subnets            = aws_subnet.pub[*].id
  tags = {
    Name = "my-lb"
  }
}

resource "aws_lb_target_group" "target_gro" {
  name     = "my-target-group"
  port     = 80
  protocol = "HTTP"
  vpc_id   = aws_vpc.my_vpc.id
  health_check {
    path                = "/"
    protocol            = "HTTP"
    interval            = 30
    timeout             = 5
    healthy_threshold   = 3
    unhealthy_threshold = 3
  }
}

# resource "aws_lb_target_group_attachment" "attach" {
#   target_group_arn = aws_lb_target_group.target_gro.arn
#   target_id        = aws_instance.web.id
#   port             = 80

# }

resource "aws_lb_listener" "listener" {
  load_balancer_arn = aws_lb.alb.arn
  port              = 80
  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.target_gro.arn
  }
}