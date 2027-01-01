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

  owners = ["099720109477"] # Canonical
}

resource "aws_instance" "learner_instance" {
  ami                         = data.aws_ami.ubuntu.id
  instance_type               = "t3.micro"
  subnet_id                   = var.subnet_id
  associate_public_ip_address = true
  vpc_security_group_ids      = [aws_security_group.learner_web.id]
  user_data                   = <<-EOF
    #!/bin/bash
    apt-get update
    apt-get install -y nginx
    echo "<h1>${var.message}</h1>" > /var/www/html/index.html
  EOF

  tags = {
    Name = "${var.name}-server"
  }
}

resource "aws_security_group" "learner_web" {
  name_prefix = "${var.name}-sg"
  description = "allow web traffic from port 80"
  vpc_id      = var.vpc_id

  tags = {
    Name = "${var.name}-sg"
  }
  lifecycle {
    create_before_destroy = true
  }
}

resource "aws_vpc_security_group_ingress_rule" "learner_allow_web" {
  security_group_id = aws_security_group.learner_web.id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 80
  ip_protocol       = "tcp"
  to_port           = 80
}

resource "aws_vpc_security_group_egress_rule" "allow_all_traffic_ipv4" {
  security_group_id = aws_security_group.learner_web.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1"
}
