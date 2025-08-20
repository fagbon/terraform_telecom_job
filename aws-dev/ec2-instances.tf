#create appgw01 ec2_instance 
resource "aws_instance" "appgw01" {
  instance_type               = var.instance_type
  ami                         = local.mappings.RegionMap[data.aws_region.current.name]["RedHat9"]
  subnet_id                   = aws_subnet.private_subnet1.id
  iam_instance_profile        = "#name-ec2-profile"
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


#create oam01 ec2_instance 
resource "aws_instance" "oam01" {
  instance_type               = var.instance_type
  ami                         = local.mappings.RegionMap[data.aws_region.current.name]["RedHat9"]
  subnet_id                   = aws_subnet.private_subnet1.id
  iam_instance_profile        = "#name-ec2-profile"
  associate_public_ip_address = false
  private_ip                  = var.oam_ip_address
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