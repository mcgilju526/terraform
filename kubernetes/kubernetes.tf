provider "aws" {
  region = "us-east-1"
}

data "aws_ami" "amazon_linux" {
  owners      = ["amazon"]

  filter {
    name   = "image-id"
    values = ["ami-02ffee2b2e4bc6891"]
  }
}

resource "aws_key_pair" "cluster_key" {
  key_name   = "cluster-key"
  public_key = file("/Users/justin/.ssh/test1-key.pub")
}

resource "aws_instance" "test1" {
  ami                         = data.aws_ami.amazon_linux.id
  instance_type               = "t3.small"
  associate_public_ip_address = true

  vpc_security_group_ids = [
    aws_security_group.test1_ssh.id
  ]

  root_block_device {
    volume_size = 20  # Set this to 20GB
    volume_type = "gp3"
  }
  
  key_name = aws_key_pair.test1_key.key_name

  tags = {
    Name = "test1"
  }
}

resource "aws_instance" "node01" {
  ami			     = data.aws_ami.amazon_linux.id
  instance_type              = "t3.small"
  associate_public_ip_address = true

  vpc_security_group_ids = [
    aws_security_group.test1_ssh.id
  ]

  root_block_device {
    volume_size = 20
    volume_type = "gp3"
  }

  key_name = aws_key_pair.cluster_key.key_name

  tags = {
    Name = "node01"
  }
}

resource "aws_instance" "node02" {
  ami                        = data.aws_ami.amazon_linux.id
  instance_type              = "t3.small"
  associate_public_ip_address = true

  vpc_security_group_ids = [
    aws_security_group.test1_ssh.id
  ]

  root_block_device {
    volume_size = 20
    volume_type = "gp3"
  }

  key_name = aws_key_pair.cluster_key.key_name

  tags = {
    Name = "node02"
  }
}

resource "aws_instance" "node03" {
  ami                        = data.aws_ami.amazon_linux.id
  instance_type              = "t3.small"
  associate_public_ip_address = true

  vpc_security_group_ids = [
    aws_security_group.test1_ssh.id
  ]

  root_block_device {
    volume_size = 20
    volume_type = "gp3"
  }

  key_name = aws_key_pair.cluster_key.key_name

  tags = {
    Name = "node03"
  }
}

