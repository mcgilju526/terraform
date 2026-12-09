data "aws_vpc" "default" {
  default = true
}

resource "aws_security_group" "sec_test1" {
  name        = "sec-test1-ssh"
  description = "Allow SSH for test1"
  vpc_id      = data.aws_vpc.default.id

  ingress {
    from_port   = 6443
    to_port     = 6443
    protocol    = "tcp"
    cidr_blocks = ["172.31.0.0/16"] # your subnet
  }

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["73.237.6.242/32", "172.31.0.0/16", "158.74.38.134/32", "104.129.205.177/32", "136.226.0.0/16", "170.85.0.0/16"]
  }

  ingress {
    from_port   = 10250
    to_port     = 10250
    protocol    = "tcp"
    cidr_blocks = ["172.31.0.0/16"]
  }

  ingress { # grafana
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

  ingress {
    from_port   = 30500
    to_port     = 30500
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

# Chatterbox Kubernetes NodePort

  ingress {
    from_port   = 31905
    to_port     = 31905
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0", "136.226.82.250/32"]
  }

  #test ping
  ingress {
    from_port   = -1
    to_port     = -1
    protocol    = "icmp"
    cidr_blocks = ["172.31.0.0/16"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  lifecycle {
    create_before_destroy = true
  }
}

#resource "aws_key_pair" "justin_k8s" {
#  key_name   = "test1-key"
#  public_key = file("/home/justin/.ssh/justin_k8s.pub")
#}


