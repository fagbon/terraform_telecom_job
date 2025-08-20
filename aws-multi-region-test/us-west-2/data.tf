# Retrieve information about caller identity and the current region
data "aws_caller_identity" "current" {}

# Use data source to get all availability zones in the current region
data "aws_availability_zones" "available_zones" {}

# Retrieve information about the current region
data "aws_region" "current" {}

# Retrieve information about the replica region (if needed)
data "aws_region" "replica" {}



# Data source to retrieve the Application secret
data "aws_secretsmanager_secret" "apprdssave" {
  name = "AppRDSPasswdSecret35"
  depends_on = [
    aws_secretsmanager_secret.AppRDSSecret
  ]
}

# Retrieve Application secret version dynamically
data "aws_secretsmanager_secret_version" "AppRDSSecretVersion" {
  secret_id = data.aws_secretsmanager_secret.apprdssave.id
  version_stage = "AWSCURRENT"
}


# Data source to retrieve the Reporting secret
data "aws_secretsmanager_secret" "reprdssave" {
  name = "RepRDSPasswdSecret35"
  depends_on = [
    aws_secretsmanager_secret.RepRDSSecret
  ]
}

# Retrieve Reporting secret version dynamically
data "aws_secretsmanager_secret_version" "RepRDSSecretVersion" {
  secret_id = data.aws_secretsmanager_secret.reprdssave.id
  version_stage = "AWSCURRENT"
}
