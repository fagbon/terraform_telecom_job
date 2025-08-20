#create AppRDSCluster Password Secret
resource "aws_secretsmanager_secret" "AppRDSSecret" {
  name        = "AppRDSPasswdSecret35"
  description = "This is the credentials secret for the Application RDS DB Cluster"
  replica {
    region     = "us-west-1"
    kms_key_id = aws_kms_replica_key.rds_replica.id
  }

  # kms_key_id  = aws_kms_key.AppRDskey.id ( kms key used if necessary)

  tags = {
    Name = join(":", ["sct", data.aws_region.current.name, var.environment, "AppRDSCluster"])
  }
}
#Create AppRDSCluster Versioning
resource "aws_secretsmanager_secret_version" "AppRDSSecretVersion" {
  secret_id     = aws_secretsmanager_secret.AppRDSSecret.id
  secret_string = random_password.app_db_password.result
}



#ceate RepRDSCluster Password Secret
resource "aws_secretsmanager_secret" "RepRDSSecret" {
  name        = "RepRDSPasswdSecret35"
  description = "This is the credentials secret for the Reporting RDS DB Cluster"

  replica {
    region     = "us-west-1"
    kms_key_id = aws_kms_replica_key.rds_replica.id
  }

  #kms_key_id  = aws_kms_key.RepRDskey.id  ( kms key used if necessary)


  tags = {
    Name = join(":", ["sct", data.aws_region.current.name, var.environment, "RepRDSCluster"])
  }
}

#Create RepRDSCluster Versioning
resource "aws_secretsmanager_secret_version" "RepRDSSecretVersion" {
  secret_id     = aws_secretsmanager_secret.RepRDSSecret.id
  secret_string = random_password.rep_db_password.result
}



resource "random_password" "app_db_password" {
  length           = 20
  upper            = false
  special          = false
  override_special = "_%@"
}

resource "random_password" "rep_db_password" {
  length           = 20
  upper            = false
  special          = false
  override_special = "_%@"
} 