resource "aws_security_group" "my_sg1" {
  vpc_id = aws_vpc.my_vpc.id
  name   = var.sg.name
}

resource "aws_vpc_security_group_ingress_rule" "ingress" {
  count             = length(var.sg.ingress_rules)
  from_port         = var.sg.ingress_rules[count.index].from_port
  to_port           = var.sg.ingress_rules[count.index].to_port
  cidr_ipv4         = var.sg.ingress_rules[count.index].cidr_ipv4
  ip_protocol       = var.sg.ingress_rules[count.index].ip_protocol
  security_group_id = aws_security_group.my_sg1.id
  tags = {
    Name = var.sg.ingress_rules[count.index].name
  }
}

resource "aws_vpc_security_group_egress_rule" "egress" {
  from_port         = -1
  to_port           = -1
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1"
  security_group_id = aws_security_group.my_sg1.id
  tags = {
    Name = "Egress"
  }
}
