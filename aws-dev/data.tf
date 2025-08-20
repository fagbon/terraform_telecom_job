# Retrieve information about caller identity and the current region
data "aws_caller_identity" "current" {}

# Use data source to get all availability zones in the current region
data "aws_availability_zones" "available_zones" {}

# Retrieve information about the current region
data "aws_region" "current" {}

# Retrieve information about the replica region (if needed)
data "aws_region" "replica" {}

/*# Retrieve information about replica availability zone (if needed)
data "aws_availability_zones" "available_zones_us-west" {
  provider = aws.replica
}*/



# Data creation for the RDSSecret lambda function

# Retrieve the secret information for the replica RDS cluster
data "aws_secretsmanager_secret" "RepRDScustom_endpoint" {
  name = aws_secretsmanager_secret.RepRDSSecret.id # Adjust the name to match your actual secret name
}

#Retrieve the secret version for the replica RDS cluster
data "aws_secretsmanager_secret_version" "RepRDS_secret" {
  secret_id = data.aws_secretsmanager_secret.RepRDScustom_endpoint.id
}

# Retrieve the secret information for the application RDS cluster
data "aws_secretsmanager_secret" "AppRDScustom_endpoint" {
  name = aws_secretsmanager_secret.AppRDSSecret.id # Adjust the name to match your actual secret name
}

# Retrieve the secret version for the application RDS cluster
data "aws_secretsmanager_secret_version" "AppRDS_secret" {
  secret_id = data.aws_secretsmanager_secret.AppRDScustom_endpoint.id
}

# Retrieve Reporting secret version dynamically
data "aws_secretsmanager_secret_version" "RepRDSSecretVersion" {
  secret_id = data.aws_secretsmanager_secret.reprdssave.id
}

# Retrieve Application secret version dynamically
data "aws_secretsmanager_secret_version" "AppRDSSecretVersion" {
  secret_id = data.aws_secretsmanager_secret.apprdssave.id
}

data "aws_secretsmanager_secret" "apprdssave" {
  name = "AppRDSPasswdSecret03"
  depends_on = [
    aws_secretsmanager_secret.AppRDSSecret
  ]

}

data "aws_secretsmanager_secret" "reprdssave" {
  name = "RepRDSPasswdSecret03"
  depends_on = [
    aws_secretsmanager_secret.RepRDSSecret
  ]

}