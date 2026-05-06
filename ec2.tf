resource "aws_key_pair" "key" {
  key_name   = var.key_pair.name
  public_key = file(var.key_pair.public_key)
}

data "aws_ami" "ubuntu" {
  most_recent = true
  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"]
  }
  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
  owners = ["099720109477"]
}

resource "aws_instance" "web" {
  ami                         = data.aws_ami.ubuntu.id
  instance_type               = "t3.medium"
  vpc_security_group_ids      = [aws_security_group.my_sg1.id]
  subnet_id                   = aws_subnet.pub[0].id
  associate_public_ip_address = true
  key_name                    = aws_key_pair.key.key_name
  tags = {
    Name = "Ubuntu"
  }

  # user_data_base64  = base64encode(<<-EOF
  # #!/bin/bash
  # set -e
  # apt-get update -y
  # apt-get install nginx -y 
  # systemctl enable nginx
  # systemctl start nginx
  # EOF
  # )
  user_data = <<-EOF
  #!/bin/bash
  set -ex 
  apt-get update -y

  apt-get install -y nginx unzip wget

  systemctl enable nginx
  systemctl start nginx 

  cd /tmp

  wget https://templatemo.com/tm-zip-files-2020/templatemo_620_compression.zip
  unzip templatemo_620_compression.zip
  
  cd templatemo_620_compression

  rm -rf /var/www/html/*
  cp -r * /var/www/html/

  systemctl restart nginx
  EOF
}


