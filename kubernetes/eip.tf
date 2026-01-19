resource "aws_eip" "test1_eip" {
  domain = "vpc"

  tags = {
    Name = "test1-controlplane-eip"
  }
}

resource "aws_eip_association" "test1_eip_assoc" {
  instance_id   = aws_instance.test1.id
  allocation_id = aws_eip.test1_eip.id
}

# 3. Output the static IP for easy access
output "control_plane_ip" {
  value = aws_eip.test1_eip.public_ip
}
