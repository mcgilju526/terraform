data "aws_vpc" "default" {
  default = true
}

resource "aws_security_group" "test1_ssh" {
  name        = "test1-ssh"
  description = "Allow SSH for test1"
  vpc_id      = data.aws_vpc.default.id

   ingress {
    from_port   = 6443
    to_port     = 6443
    protocol    = "tcp"
    cidr_blocks = ["172.31.0.0/16"]  # your subnet
  }

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["73.237.6.242/32", "172.31.0.0/16"]
  }

  ingress {
    from_port   = 10250
    to_port     = 10250
    protocol    = "tcp"
    cidr_blocks = ["172.31.0.0/16"]
  }

  ingress {                            # grafana
    from_port   = 3000
    to_port     = 3000
    protocol    = "tcp"
    cidr_blocks = ["172.31.0.0/16"]
  }

  ingress {
    from_port   = 30259
    to_port     = 30259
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

resource "aws_key_pair" "test1_key" {
  key_name   = "test1-key"
  public_key = file("~/.ssh/test1-key.pub")
}
