variable "aws_vpc" {
  type = object({
    name       = string
    cidr_block = string
  })
}

variable "pub_subnet" {
  type = list(object({
    name                    = string
    cidr_block              = string
    availability_zone       = string
    map_public_ip_on_launch = bool
  }))
}
variable "private_subnet" {
  type = list(object({
    name                    = string
    cidr_block              = string
    availability_zone       = string
    map_public_ip_on_launch = bool
  }))
}
variable "sg" {
  type = object({
    name = string
    ingress_rules = list(object({
      name        = string
      ip_protocol = string
      from_port   = number
      to_port     = number
      cidr_ipv4   = string
    }))
  })
}

variable "key_pair" {
  type = object({
    name       = string
    public_key = optional(string, "~/.ssh/id_ed25519.pub")
  })
}

variable "webserver_info" {
  type = object({
    username = string
  })
}

variable "alb_sg" {
  type = object({
    name        = string
    from_port   = number
    to_port     = number
    cidr_blocks = string
    ip_protocol = string
  })
}

variable "alb" {
  type = object({
    name = string

  })
}