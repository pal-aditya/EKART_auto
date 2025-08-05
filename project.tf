variable "allowed_ports" {
  default = [22,8081, 8080, 80, 443]
}

#resource "aws_key_pair" "infra_key" {
#  key_name   = "infra"
#  public_key = "immutable-infra"
#}

resource "aws_security_group" "web_sg" {
  name        = "web-security-group"
  description = "Allow inbound traffic on selected ports"

  dynamic "ingress" {
    for_each = var.allowed_ports
    content {
      description = "Allow port ${ingress.value}"
      from_port   = ingress.value
      to_port     = ingress.value
      protocol    = "tcp"
      cidr_blocks = ["0.0.0.0/0"]
    }
  }

  egress {
    description = "Allow all outbound traffic"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_instance" "web_instance" {
  ami           = "ami-0464f6db63f7bdea0"
  instance_type = "t3.micro"
  key_name      = "immutable-infra"

  vpc_security_group_ids = [aws_security_group.web_sg.id]

  provisioner "remote-exec" {
    inline = [
#      "su ubuntu",
      "sudo apt update",
      "bash /home/ubuntu/packer.sh",
      "cd /home/ubuntu/Ecommerce/",
      "sudo docker compose up -d"
    ]

    connection {
      type        = "ssh"
      user        = "ubuntu"
      private_key = file("/home/Redis/infra.pem")
      host        = self.public_ip
    }
  }

  tags = {
    Name = "web-server"
  }
}


output "public_ip" {
  value = [aws_instance.web_instance.public_ip]
}
