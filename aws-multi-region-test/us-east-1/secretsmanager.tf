#create AppRDSCluster Password Secret
resource "aws_secretsmanager_secret" "AppRDSSecret" {
  name        = "AppRDSPasswdSecret10"
  description = "This is the credentials secret for the Application RDS DB Cluster"
  replica {
    region     = "us-west-2"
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

/*#Create AppRDSCluster lambda function rotation arn 
resource "aws_secretsmanager_secret_rotation" "AppRDSSSecret" {
  secret_id = aws_secretsmanager_secret.AppRDSSecret.id
 depends_on = [
    aws_iam_role.lambda_execution_role
  ]

  #rotation_lambda_arn = aws_lambda_function.AppRDSsecret_rotation_lambda.arn  #put back after testing data

  rotation_rules {
    automatically_after_days = 30
  }

}*/




#ceate RepRDSCluster Password Secret
resource "aws_secretsmanager_secret" "RepRDSSecret" {
  name        = "RepRDSPasswdSecret10"
  description = "This is the credentials secret for the Reporting RDS DB Cluster"

  replica {
    region     = "us-west-2"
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


/*#Create RepRDSCluster lambda function rotation arn 
resource "aws_secretsmanager_secret_rotation" "RepRDSSecret" {
  secret_id = aws_secretsmanager_secret.RepRDSSecret.id

  #rotation_lambda_arn = aws_lambda_function.RDSsecret_rotation_lambda.arn (oh hold for now, until after data test)

  rotation_rules {
    automatically_after_days = 30
  }

}*/



#create write endpoint secret for Reporting RDS Cluster
resource "aws_secretsmanager_secret" "SecretRepRdsEndpointWrite" {
  description = "This is the write endpoint for the Reporting RDS Cluster"
  name        = "RepRDSPasswdSecret-Write10"


  replica {
    region     = "us-west-2"
    kms_key_id = aws_kms_replica_key.rds_replica.id
  }
}

#Create RepRDSCluster write endpoint Versioning
resource "aws_secretsmanager_secret_version" "SecretRepRdsEndpointWriteversion" {
  secret_id = aws_secretsmanager_secret.SecretRepRdsEndpointWrite.id



  secret_string = jsonencode({
    username = "admin"
    password = random_password.db_password.result
    // Add other necessary fields here
  })
}

#create write endpoint secret for Application RDS Cluster
resource "aws_secretsmanager_secret" "SecretAppRdsEndpointWrite" {
  description = "This is the write endpoint for the Application RDS Cluster"
  name        = "end-us-east-1-test-rdsapp-w10"


  replica {
    region     = "us-west-2"
    kms_key_id = aws_kms_replica_key.rds_replica.id
  }

}
#Create AppRDSCluster write endpoint Versioning
resource "aws_secretsmanager_secret_version" "SecretAppRdsEndpointWriteversion" {
  secret_id = aws_secretsmanager_secret.SecretAppRdsEndpointWrite.id



  secret_string = jsonencode({
    username = "admin"
    password = random_password.db_password.result
    // Add other necessary fields here
  })
}

resource "random_password" "app_db_password" {
  length           = 20
  upper            = false
  special          = false
  override_special = "_%@"
}

resource "random_password" "db_password" {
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