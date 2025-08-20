# environment variables
variable "region" {
  description = "region to create resources"
  type        = string
}

variable "project_name" {
  description = "project name"
  type        = string
}

variable "environment" {
  description = "Used for taggin instances to know if test/dev/uat/prod"
  type        = string
}

# vpc variables
variable "vpc_cidr" {
  description = "vpc cidr block"
  type        = string
}
variable "vpc_id" {
  description = "Please enter the Vpc Id"
  type        = string
  default     = "vpc-00000000000000000"
}


variable "vpc_secondary_cidr" {
  description = "vpc secondary cidr"
  type        = string
  default     = "100.101.0.0/24"
}

variable "private_subnet1_id" {
  description = "Please enter the Subnet ID for subnet1"
  type        = string
  default     = "subnet-00000000000000000"
}
variable "private_subnet1_cidr" {
  description = "private_subnet1"
  type        = string
}
variable "private_subnet1_short_param" {
  description = "Please enter the first three IP octets  for the private subnet 1"
  type        = string
  default     = "10.0.0"
}

variable "private_subnet2_cidr" {
  description = "private_subnet2"
  type        = string
}
variable "private_subnet2_id" {
  description = "Please enter the Subnet ID for subnet2"
  type        = string
  default     = "subnet-00000000000000000"
}
variable "private_subnet2_short_param" {
  description = "Please enter the first three IP octets for the private subnet 2"
  type        = string
  default     = "10.0.0"
}


variable "public_subnet1_cidr" {
  description = "public_subnet1"
  type        = string
}




#ec2 instances
variable "ec2_post_install_script" {
  type    = string
  default = "#{}"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t2.medium"
}


#ec2 interface private ip's 
variable "app_ip_address" {
  description = "Ip Address for App GW Interface for az1r (ss7 license need mac to stay the same)"
  type        = string
  default     = "10.0.0.137"
}

variable "oam_ip_address" {
  description = "IP Address for OAM EC2 node (make sure it's within the subnet size)"
  type        = string
  default     = "10.0.0.136"
}

#rd instances
variable "rep_db_instance_type" {
  description = "Reporting Db instance type"
  type        = string
}

variable "app_db_instance_type" {
  description = "App Db instance type"
  type        = string
}

#backtrack window
variable "backtrack_window" {
  description = "Time in seconds to allow for backtrack"
  type        = string
  default     = "7200"
}

#retention period for param
variable "backup_retention_period" {
  description = "Time in days to retain backups"
  type        = string
  default     = "7"
}


#identifiers
variable "app_db_cluster_identifier" {
  description = "Application DB Cluster Name"
  type        = string
}

variable "rep_db_cluster_identifier" {
  description = "Reporting DB Cluster Name"
  type        = string
}

#rds clusters 
variable "app_global_db_cluster_name" {
  description = "Application Global DB Cluster Name"
  type        = string
}

variable "rep_global_db_cluster_name" {
  description = "Reporting Global DB Cluster Name"
  type        = string
}

#database encryption
variable "db_storage_encrypted" {
  description = "Enable DB Encryption."
  type        = string
  default     = "true"
}

#database engine 
variable "engine" {
  description = "The database engine to use"
  type        = string
}

#database engine version 
variable "engine_version" {
  description = "The database engine to use"
  type        = string
}

#kms key 
variable "rdsstoragekey" {
  description = "KMS Key Alias"
  type        = string
  default     = "multi-region-rds-cluster"
}

#Database Credentials
variable "db_username" {
  description = "Database administrator password"
  type        = string
}

#Database Credentials
variable "db_password" {
  description = "Database administrator password"
  type        = string
}




#Dynamodb variables
variable "allowed_list_table_name" {
  description = "Table name for AllowedList"
  type        = string
  default     = "AllowedList"
}

variable "allowed_list_table_billing_mode" {
  description = "billing mode PROVISIONED or PAY_PER_REQUEST"
  type        = string
  default     = "PAY_PER_REQUEST"
}

variable "webhook_configs_table_name" {
  description = "Table name for WebhookConfigs"
  type        = string
  default     = "WebhookConfigs"
}

variable "webhook_configs_table_billing_mode" {
  description = "billing mode PROVISIONED or PAY_PER_REQUEST"
  type        = string
  default     = "PAY_PER_REQUEST"
}

variable "sms_iwf_messages_table_name" {
  description = "Table name for SmsIwfMessages"
  type        = string
  default     = "SmsIwfMessages"
}

variable "sms_iwf_messages_table_billing_mode" {
  description = "billing mode PROVISIONED or PAY_PER_REQUEST"
  type        = string
  default     = "PAY_PER_REQUEST"
}