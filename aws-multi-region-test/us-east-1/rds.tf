#Create Application Global db cluster
resource "aws_rds_global_cluster" "app_global-db-cluster" {
  global_cluster_identifier = var.app_global_db_cluster_name
  engine                    = var.engine
  engine_version            = var.engine_version
  database_name             = "AppRDSCluster"
  #deletion_protection        = false #Only use as needed in your configuration
  #storage_encrypted          = true
}


#Create Application RDs cluster
resource "aws_rds_cluster" "app_rds_cluster" {

  cluster_identifier        = var.app_db_cluster_identifier
  database_name             = "AppRDSCluster"
  engine                    = var.engine
  engine_version            = var.engine_version
  engine_mode               = "provisioned"
  final_snapshot_identifier = "my-final-snapshot-rep"
  global_cluster_identifier = aws_rds_global_cluster.app_global-db-cluster.id
  master_password           = data.aws_secretsmanager_secret_version.AppRDSSecretVersion.secret_string
  #master_password             = "new_password_within_41_characters" #Only use as needed
  master_username     = var.db_username
  skip_final_snapshot = true


  serverlessv2_scaling_configuration {
    max_capacity = 8
    min_capacity = 0.5
  }


  #App security group
  vpc_security_group_ids = [
    aws_security_group.data_base_security_group.id
    # Add additional security group IDs if needed
  ]
  db_subnet_group_name = aws_db_subnet_group.app_rds_subnet_group.id
  storage_encrypted    = false
  #kms_key_id           = aws_kms_key.RDskey.id

  tags = {
    Name = "rds:dbc:${data.aws_region.current.name}:${var.environment}:${local.stack_name}"
  }
}


#Create Application RDs cluster instance
resource "aws_rds_cluster_instance" "app_rdsdb_instance1" {
  cluster_identifier           = aws_rds_cluster.app_rds_cluster.id # Use the identifier of the RDS cluster
  identifier                   = var.app_db_cluster_identifier
  engine                       = aws_rds_cluster.app_rds_cluster.engine
  engine_version               = aws_rds_cluster.app_rds_cluster.engine_version
  instance_class               = var.app_db_instance_type
  publicly_accessible          = false
  auto_minor_version_upgrade   = true
  monitoring_interval          = 0
  performance_insights_enabled = false
  tags = {
    Name = "rds:appdbi01:${data.aws_region.current.name}:${var.environment}:${local.stack_name_apprds}"
  }

}

resource "aws_rds_cluster_instance" "app_rdsdb_instance2" {
  count                        = 1
  engine                       = aws_rds_cluster.app_rds_cluster.engine
  engine_version               = aws_rds_cluster.app_rds_cluster.engine_version
  identifier                   = "${var.app_db_cluster_identifier}-2"
  cluster_identifier           = aws_rds_cluster.app_rds_cluster.id
  instance_class               = var.app_db_instance_type
  publicly_accessible          = false
  auto_minor_version_upgrade   = true
  monitoring_interval          = 0
  performance_insights_enabled = false
  tags = {
    Name = "rds:appdbi02:${data.aws_region.current.name}:${var.environment}:${local.stack_name}"
  }
  depends_on = [
    aws_rds_cluster_instance.app_rdsdb_instance1 # Change as needed as per how many primary instances are running before reporting db clusters start creating.
  ]
}


#Rep global cluster identifier 
resource "aws_rds_global_cluster" "rep_global-db-cluster" {
  global_cluster_identifier = var.rep_global_db_cluster_name
  engine                    = var.engine
  engine_version            = var.engine_version
  database_name             = "RepRDSCluster"
  #deletion_protection        = false #Only use as needed in your configuration
  #storage_encrypted          = true
}

#create RepRDs cluster
resource "aws_rds_cluster" "rep_rds_cluster" {
  cluster_identifier        = var.rep_db_cluster_identifier
  database_name             = "RepRDSCluster"
  engine                    = var.engine
  engine_version            = var.engine_version
  engine_mode               = "provisioned"
  final_snapshot_identifier = "my-final-snapshot-rep"
  global_cluster_identifier = aws_rds_global_cluster.rep_global-db-cluster.id
  master_username           = var.db_username
  master_password           = data.aws_secretsmanager_secret_version.RepRDSSecretVersion.secret_string
  #join("", ["{{resolve:secretsmanager:", data.aws_secretsmanager_secret_version.RepRDS_secret.id, ":SecretString:password}}"])
  skip_final_snapshot = true

  serverlessv2_scaling_configuration {
    max_capacity = 8
    min_capacity = 0.5
  }
  depends_on = [
    aws_rds_cluster_instance.app_rdsdb_instance2 # Change as needed as per how many primary instances are running before reporting db clusters start creating.
  ]

  #Rep security group
  vpc_security_group_ids = [
    aws_security_group.data_base_security_group.id
    # Add additional security group IDs if needed
  ]


  db_subnet_group_name = aws_db_subnet_group.rep_rds_subnet_group.id
  storage_encrypted    = false
  #kms_key_id           = aws_kms_key.RDskey.id

  tags = {
    Name = "rds:dbc:${data.aws_region.current.name}:${var.environment}:${local.stack_name}"
  }
}


resource "aws_rds_cluster_instance" "rep_rdsdb_instance1" {
  engine                       = aws_rds_cluster.rep_rds_cluster.engine
  engine_version               = aws_rds_cluster.rep_rds_cluster.engine_version
  cluster_identifier           = aws_rds_cluster.rep_rds_cluster.id
  identifier                   = var.rep_db_cluster_identifier
  instance_class               = var.rep_db_instance_type
  publicly_accessible          = false
  auto_minor_version_upgrade   = true
  monitoring_interval          = 0
  performance_insights_enabled = false
  tags = {
    Name = "rds:repdbi01:${data.aws_region.current.name}:${var.environment}:${local.stack_name_reprds}"
  }
}


resource "aws_rds_cluster_instance" "rep_rdsdb_instance2" {
  engine                       = aws_rds_cluster.rep_rds_cluster.engine
  engine_version               = aws_rds_cluster.rep_rds_cluster.engine_version
  cluster_identifier           = aws_rds_cluster.rep_rds_cluster.id
  identifier                   = "${var.rep_db_cluster_identifier}-2"
  instance_class               = var.rep_db_instance_type
  publicly_accessible          = false
  auto_minor_version_upgrade   = true
  monitoring_interval          = 0
  performance_insights_enabled = false
  tags = {
    Name = "rds:repdbi02:${data.aws_region.current.name}:${var.environment}:${local.stack_name}"
  }
  depends_on = [
    aws_rds_cluster_instance.rep_rdsdb_instance1 # Change as needed as per how many primary instances are running before reporting db clusters start creating.
  ]
}


