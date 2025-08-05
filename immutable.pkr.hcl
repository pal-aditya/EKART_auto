source "amazon-ebs" "Ecommerce" {
  profile       = "blunt"
  region        = "ap-south-2"
  ssh_username  = "ubuntu"
  ami_name      = "Ecommerce"
  instance_type = "t3.micro"
  source_ami_filter {
    most_recent = true
    owners      = ["099720109477"]
    filters = {
      name                = "ubuntu/images/*ubuntu-jammy-22.04-amd64-server-*"
      virtualization-type = "hvm"
      root-device-type    = "ebs"

    }
  }
}

variable token {
  type = string
}

build {
  sources = ["source.amazon-ebs.Ecommerce"]
  name    = "Ecommerce"

  provisioner "file" {
    source      = "/home/Redis/packer/packer.sh"
    destination = "/home/ubuntu/packer.sh"
  }

  provisioner "shell" {
    inline = [
      "chmod +x /home/ubuntu/packer.sh",
      "bash /home/ubuntu/packer.sh",
      "echo 'machine github.com login k609627@gmail.com password ${var.token}' > ~/.netrc",
      "chmod 600 ~/.netrc",
      "git clone https://github.com/pal-aditya/Ecommerce.git -b blunt"
    ]
  }
}
