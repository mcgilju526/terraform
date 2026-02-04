resource "aws_instance" "nfs_server" {
  ami                        = data.aws_ami.amazon_linux.id
  instance_type              = "t3.small"
  associate_public_ip_address = true

  vpc_security_group_ids = [
    aws_security_group.nfs_sg.id
  ]

  root_block_device {
    volume_size = 20
    volume_type = "gp3"
  }

  key_name = aws_key_pair.cluster_key.key_name

  tags = {
    Name = "nfs_server"
  }
}

resource "aws_security_group" "nfs_sg" {
  name        = "nfs_sg"
  description = "Allow NFS file sharing"
  vpc_id      = data.aws_vpc.default.id

   ingress {
    from_port   = 2049
    to_port     = 2049
    protocol    = "tcp"
    cidr_blocks = ["73.237.6.242/32"]  # your subnet
  }

   ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["73.237.6.242/32"]  # your subnet
  }

   egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

