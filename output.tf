output "vpc" {
  value = aws_vpc.my_vpc.id
}

output "pub_subnet" {
  value = aws_subnet.pub[*].id
}
output "private_subnet" {
  value = aws_subnet.pri[*].id
}

output "Internet-Gateway" {
  value = aws_internet_gateway.rigw.id
}

output "sg_id" {
  value = aws_security_group.my_sg1.id
}

output "ip" {
  value = aws_instance.web.public_ip
}

output "server" {
  value = format("ssh %s@%s", var.webserver_info.username, aws_instance.web.public_ip)
}

output "alb_dns" {
  value = aws_lb.alb.dns_name
}

output "asg_name" {
  value = aws_autoscaling_group.asg.name
}
output "launch_template" {
  value = aws_launch_template.lt.id
}