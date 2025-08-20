#Create RDsKMSKey
resource "aws_kms_key" "RDskey" {
  description             = "Multi-region key for Secrets Manager"
  enable_key_rotation     = true
  multi_region            = true
  deletion_window_in_days = 30

  tags = {
    Name = "${var.project_name}-${var.environment}-RDsKey"
  }
}
#create RDsKMSKey alias
resource "aws_kms_alias" "RDskey_alias" {
  name          = "alias/${data.aws_region.current.name}-RDskey-secrets-manager"
  target_key_id = aws_kms_key.RDskey.key_id

}

#Create RDsKMSKey replica
resource "aws_kms_replica_key" "rds_replica" {
  description             = "Multi-region replica key for Secrets Manager in new_region"
  primary_key_arn         = aws_kms_key.RDskey.arn
  deletion_window_in_days = 7

  provider = aws.replica

  tags = {
    Name = "${var.project_name}-${var.environment}-rds-replica-key"
  }
}

#create RDsKMSKey replica alias
resource "aws_kms_alias" "replica_rds_alias" {
  name          = "alias/${data.aws_region.current.name}-Replica-RDskey-secrets-manager"
  target_key_id = aws_kms_replica_key.rds_replica.key_id

  provider = aws.replica
}




