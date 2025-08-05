source "amazon-ebs" "Ecomm" {
  region        = "ap-south-2"
  profile       = "blunt"
  instance_type = "t2.micro"
  ami_name      = "Ecommerce"
  ssh_username  = "ubuntu"
  source_ami_filter {
    most_recent = true

    filters = {
      name                = "ubuntu/images/*ubuntu-jammy-22.04-amd64-server-*"
      root-device-type    = "ebs"
      virtualization-type = "hvm"
    }
    owners = ["099720109477"]
  }
}

variable "token" {
  type = string
}

build {
  name    = "Ecommerce"
  sources = ["source.amazon-ebs.Ecomm"]

  provisioner "shell" {
    inline = ["echo 'Git cloning'", "cd ~/",
      "echo 'machine github.com login k609627@gmail.com password ${var.token}' > ~/.netrc",
      "chmod 600 ~/.netrc",
      "git clone https://github.com/pal-aditya/Ecommerce.git -b blunt"
    ]
  }
}
