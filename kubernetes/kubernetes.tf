provider "aws" {
  region = "us-east-1"
}



resource "aws_key_pair" "justin_k8s" {
  key_name   = "justin-k8s"
  public_key = trimspace(file(pathexpand("~/.ssh/justin_k8s.pub")))

  lifecycle {
    ignore_changes = [public_key]
  }
}

resource "aws_instance" "test1" {
  ami                         = "ami-02ffee2b2e4bc6891"
  instance_type               = "t3.small"
  associate_public_ip_address = true

  vpc_security_group_ids = [
    aws_security_group.sec_test1.id
  ]

  root_block_device {
    volume_size = 20 # Set this to 20GB
    volume_type = "gp3"
  }

  key_name = aws_key_pair.justin_k8s.key_name

  tags = {
    Name = "test1"
  }
}

resource "aws_instance" "node01" {
  ami                         = "ami-02ffee2b2e4bc6891"
  instance_type               = "t3.small"
  associate_public_ip_address = true

  vpc_security_group_ids = [
    aws_security_group.sec_test1.id
  ]

  root_block_device {
    volume_size = 20
    volume_type = "gp3"
  }

  key_name = aws_key_pair.justin_k8s.key_name

  tags = {
    Name = "node01"
  }
}

resource "aws_instance" "node02" {
  ami                         = "ami-02ffee2b2e4bc6891"
  instance_type               = "t3.small"
  associate_public_ip_address = true

  vpc_security_group_ids = [
    aws_security_group.sec_test1.id
  ]

  root_block_device {
    volume_size = 20
    volume_type = "gp3"
  }

  key_name = aws_key_pair.justin_k8s.key_name

  tags = {
    Name = "node02"
  }
}

resource "aws_instance" "node03" {
  ami                         = "ami-02ffee2b2e4bc6891"
  instance_type               = "t3.small"
  associate_public_ip_address = true

  vpc_security_group_ids = [
    aws_security_group.sec_test1.id
  ]

  root_block_device {
    volume_size = 20
    volume_type = "gp3"
  }

  key_name = aws_key_pair.justin_k8s.key_name

  tags = {
    Name = "node03"
  }
}

