# AMI

resource "aws_ami_from_instance" "my_ami" {
  name               = "ami-from-ec2"
  source_instance_id = aws_instance.web.id
  depends_on         = [aws_instance.web]
}

# resource "aws_instance" "new_ec2" {
#   count         = 3
#   ami           = aws_ami_from_instance.my_ami.id
#   instance_type = "t3.micro"
#   tags = {
#     Name = "Server-${count.index}"
#   }
# }


# Create Launch Template
resource "aws_launch_template" "lt" {
  name_prefix   = "my-template"
  image_id      = aws_ami_from_instance.my_ami.id
  instance_type = "t3.micro"
  key_name      = aws_key_pair.key.key_name
  network_interfaces {
    associate_public_ip_address = true
    security_groups             = [aws_security_group.my_sg1.id]
  }
  tag_specifications {
    resource_type = "instance"
    tags = {
      Name = "LT-Instance"
    }
  }
}

