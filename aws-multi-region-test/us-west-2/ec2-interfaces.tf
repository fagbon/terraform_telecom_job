resource "aws_network_interface" "app_gw_az1_interface" {
  description = "Dialogic license is tied to this mac."
  // CF Property(GroupSet) = [
  //   var.${var.vpc_stack}-AppEc2SecurityGroup
  // ]
  private_ip = var.app_gw_az1_ip_address
  subnet_id  = aws_subnet.private_subnet1.id
  tags = {
    Name = "eni:appgw01use1az1:${data.aws_region.current.name}a:${local.stack_name_interface}"
  }
}

resource "aws_network_interface" "app_gw_az2_interface" {
  description = "Dialogic license is tied to this mac."
  // CF Property(GroupSet) = [
  //   var.${var.vpc_stack}-AppEc2SecurityGroup
  // ]
  private_ip = var.app_gw_az2_ip_address
  subnet_id  = aws_subnet.private_subnet2.id
  tags = {
    Name = "eni:appgw02use1az2:${data.aws_region.current.name}b:${local.stack_name_interface}"
  }
}

resource "aws_network_interface" "app_gw_az3_interface" {
  description = "Dialogic license is tied to this mac."
  // CF Property(GroupSet) = [
  //   var.${var.vpc_stack}-AppEc2SecurityGroup
  // ]
  private_ip = var.app_gw_az3_ip_address
  subnet_id  = aws_subnet.private_subnet3.id
  tags = {
    Name = "eni:appgw03use1az3:${data.aws_region.current.name}c:${local.stack_name_interface}"
  }
}