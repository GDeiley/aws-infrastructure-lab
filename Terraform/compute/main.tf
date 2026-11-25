provider "aws" {
  region = "us-east-1"
}

data "aws_ami" "amazon_linux" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-2023.*-x86_64"]
  }

  filter {
    name   = "architecture"
    values = ["x86_64"]
  }
}

resource "aws_instance" "web" {
  ami                    = data.aws_ami.amazon_linux.id
  instance_type          = "t3.micro"
  subnet_id              = "subnet-0c3bd25ec471190e8"
  vpc_security_group_ids = ["sg-00612ea5240d79e9e"]

  user_data = <<-EOF
  #!/bin/bash
  dnf update -y
  dnf install -y nginx
  systemctl enable nginx
  systemctl start nginx
  echo "<h1>AWS Infrastructure Lab - Successfully Hosted!</h1>" > /usr/share/nginx/html/index.html
EOF

  tags = {
    Name = "aws-infrastructure-lab-web"
  }
}