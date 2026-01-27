resource "aws_key_pair" "rails_key" {
  key_name   = "rails-key"
  public_key = file("~/.ssh/id_rsa.pub")
}

resource "aws_security_group" "rails_sg" {
  name   = "rails-sg"
  vpc_id = var.vpc_id

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["YOUR_PUBLIC_IP/32"]
  }

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_instance" "rails_ec2" {
  ami           = "ami-0f5ee92e2d63afc18" # Ubuntu 22.04 ap-south-1
  instance_type = "t3.micro"
  key_name      = aws_key_pair.rails_key.key_name

  vpc_security_group_ids = [aws_security_group.rails_sg.id]

  tags = {
    Name = "rails-prod"
  }
}
