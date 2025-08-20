resource "aws_network_interface" "app_gwy_interface" {
  description = "For Dialogic"
  private_ip = var.app_ip_address
  subnet_id  = aws_subnet.private_subnet1.id
  tags = {
    Name = "eni:appgw01az01a:${data.aws_region.current.name}a:${local.stack_name_interface}"
  }
}

