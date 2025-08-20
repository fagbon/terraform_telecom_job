
output "vpc" {
  description = "VPC ID"
  value       = var.vpc_id
}

output "vpc_cidr" {
  description = "VPC Cidr"
  value       = var.vpc_cidr
}

output "private_subnet1" {
  description = "Private Subnet 1 ID"
  value       = var.private_subnet1_id
}

output "private_subnet1_short" {
  description = "Private Subnet 1 Short (first 3 octets)"
  value       = var.private_subnet1_short_param
}

output "private_subnet2" {
  description = "Private Subnet 2 ID"
  value       = var.private_subnet2_id
}

output "private_subnet2_short" {
  description = "Private Subnet 2 Short (first 3 octets)"
  value       = var.private_subnet2_short_param
}

output "environment_export" {
  description = "Environment Export"
  value       = var.environment
}

output "oam_ec2_security_group_export" {
  description = "Oam Ec2 Security Group ID"
  value       = aws_security_group.oam_ec2_security_group.arn
}

output "app_ec2_security_group_export" {
  description = "App Ec2 Security Group ID"
  value       = aws_security_group.app_ec2_security_group.arn
}

output "data_base_security_group" {
  description = "DataBase Security Group ID"
  value       = aws_security_group.data_base_security_group.arn
}

output "eni_id" {
  description = "eni ID"
  value       = aws_network_interface.app_gwy_interface.arn
}



output "param_backtrack_window" {
  description = "Exporting parameter BacktrackWindow"
  value       = var.backtrack_window
}

output "param_app_db_instance_type" {
  description = "Exporting parameter AppDbInstanceType"
  value       = var.app_db_instance_type
}

output "param_rep_db_cluster_identifier" {
  description = "Exporting parameter RepDBClusterIdentifier"
  value       = var.rep_db_cluster_identifier
}

output "param_rep_db_instance_type" {
  description = "Exporting parameter RepDbInstanceType"
  value       = var.rep_db_instance_type
}

output "export_app_rds_passwd_secret" {
  description = "Exporting Secret name for AppRDSPasswdSecret"
  value       = aws_secretsmanager_secret_version.AppRDSSecretVersion.id
}

output "export_rep_rds_passwd_secret" {
  description = "Exporting Secret name for RepRDSPasswdSecret"
  value       = aws_secretsmanager_secret_version.RepRDSSecretVersion.id
}



output "rep_db_cluster_id_export" {
  description = "Exporting RepDBClusterId for region 2 deployment"
  value       = aws_rds_cluster.rep_rds_cluster.arn
}

output "app_db_cluster_id_export" {
  description = "Exporting AppDBClusterId for region 2 deployment"
  value       = aws_rds_cluster.app_rds_cluster.arn
}




output "param_backup_retention_period" {
  description = "Exporting parameter BackupRetentionPeriod"
  value       = var.backup_retention_period
}

output "param_app_db_cluster_identifier" {
  description = "Exporting parameter AppDBClusterIdentifier"
  value       = var.app_db_cluster_identifier
}

