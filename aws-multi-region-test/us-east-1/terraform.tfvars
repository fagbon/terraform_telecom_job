# environment variables
region       = "us-west-1"
project_name = "#name-project"
environment  = "dev"

# vpc variables   - to be changed as needed
vpc_cidr             = "10.0.0.0/16"
private_subnet1_cidr = "10.0.0.0/26"
private_subnet2_cidr = "10.0.0.0/26"
private_subnet3_cidr = "10.0.0.0/26"
public_subnet1_cidr  = "10.0.0.0/26"


# rds variables
app_db_cluster_identifier = "appdbc"
engine_version            = "8.0.mysql_aurora.3.04.1"
engine                    = "aurora-mysql"
rep_db_instance_type      = "db.serverless"
app_db_instance_type      = "db.serverless"
rep_db_cluster_identifier = "repdbc"


#rds clusters 
app_global_db_cluster_name = "#nametechnologies-app-global-db"

rep_global_db_cluster_name = "#nametechnologies-reporting-global-db"

#Database Credentials
db_username = "admin"
db_password = "new_password_within_41_characters"