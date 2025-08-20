#create appgw01 ec2_instance 
resource "aws_instance" "appgw01" {
  instance_type               = var.instance_type
  ami                         = local.mappings.RegionMap[data.aws_region.current.name]["RedHat9"]
  subnet_id                   = aws_subnet.private_subnet1.id
  iam_instance_profile        = "#nametechnologies-ec2-profile"
  associate_public_ip_address = false
  user_data                   = var.ec2_post_install_script
  tags = {
    Name  = "ec2:appgw01use1az1:${data.aws_region.current.name}a:${var.environment}:${local.stack_name}"
    Name2 = "appgw01use1az1"
    /*AppRDSPasswdSecret = var.rds_stack-AppRDSPasswdSecret
    RepRDSPasswdSecret = var.rds_stack-RepRDSPasswdSecret*/
  }
  depends_on = [aws_iam_instance_profile.ec2_instance_profile]
}

#create appgw02 ec2_instance 
resource "aws_instance" "appgw02" {
  instance_type               = var.instance_type
  ami                         = local.mappings.RegionMap[data.aws_region.current.name]["RedHat9"]
  subnet_id                   = aws_subnet.private_subnet2.id
  iam_instance_profile        = "#nametechnologies-ec2-profile"
  associate_public_ip_address = false
  user_data                   = var.ec2_post_install_script
  tags = {
    Name  = "ec2:appgw02use1az2:${data.aws_region.current.name}b:${var.environment}:${local.stack_name}"
    Name2 = "appgw02use1az2"
    /*AppRDSPasswdSecret = var.rds_stack-AppRDSPasswdSecret
    RepRDSPasswdSecret = var.rds_stack-RepRDSPasswdSecret*/
  }
  depends_on = [aws_iam_instance_profile.ec2_instance_profile]
}

#create appgw03 ec2_instance 
resource "aws_instance" "appgw03" {
  instance_type               = var.instance_type
  ami                         = local.mappings.RegionMap[data.aws_region.current.name]["RedHat9"]
  subnet_id                   = aws_subnet.private_subnet3.id
  iam_instance_profile        = "#nametechnologies-ec2-profile"
  associate_public_ip_address = false
  user_data                   = var.ec2_post_install_script
  tags = {
    Name  = "ec2:appgw03use1az3:${data.aws_region.current.name}c:${var.environment}:${local.stack_name}"
    Name2 = "appgw03use1az3"
    /*AppRDSPasswdSecret = var.rds_stack-AppRDSPasswdSecret
    RepRDSPasswdSecret = var.rds_stack-RepRDSPasswdSecret*/
  }
  depends_on = [aws_iam_instance_profile.ec2_instance_profile]
}

#create oam01 ec2_instance 
resource "aws_instance" "oam01
-" {
  instance_type               = var.instance_type
  ami                         = local.mappings.RegionMap[data.aws_region.current.name]["RedHat9"]
  subnet_id                   = aws_subnet.private_subnet1.id
  iam_instance_profile        = "#nametechnologies-ec2-profile"
  associate_public_ip_address = false
  private_ip                  = var.oam_az1_ip_address
  user_data                   = var.ec2_post_install_script
  security_groups             = [aws_security_group.oam_ec2_security_group.id]
  tags = {
    Name      = "ec2:oam01use1az1:${data.aws_region.current.name}a:${var.environment}:${local.stack_name}"
    Name2     = "oam01use1az1"
    StackName = local.stack_name
    /*AppRDSPasswdSecret = var.rds_stack-AppRDSPasswdSecret
    RepRDSPasswdSecret = var.rds_stack-RepRDSPasswdSecret*/
  }
  depends_on = [aws_iam_instance_profile.ec2_instance_profile]
}