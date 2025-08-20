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


variable "us_east1_cidr" {
  description = "Please enter the IP range (CIDR notation) for this VPC"
  type        = string
  default     = "10.200.0.0/22"
}

variable "us_east1_secondary_cidr" {
  description = "Please enter the IP range (CIDR notation) for this VPC"
  type        = string
  default     = "100.100.0.0/24"
}

variable "us_west2_cidr" {
  description = "Please enter the IP range (CIDR notation) for this VPC"
  type        = string
  default     = "10.200.4.0/22"
}

variable "us_west2_secondary_cidr" {
  description = "us_west2_secondary_cidr"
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


variable "private_subnet2_cidr" {
  description = "private_subnet2"
  type        = string
}
variable "private_subnet2_id" {
  description = "Please enter the Subnet ID for subnet2"
  type        = string
  default     = "subnet-00000000000000000"
}


variable "private_subnet3_id" {
  description = "Please enter the Subnet ID for subnet2"
  type        = string
  default     = "subnet-0ed6ca4bdf3e334dd"
}
variable "private_subnet3_cidr" {
  description = "private_subnet1"
  type        = string
}

variable "public_subnet1_id" {
  description = "Please enter the Subnet ID for subnet1"
  type        = string
  default     = "subnet-00000000000000000"
}
variable "public_subnet1_cidr" {
  description = "public_subnet1"
  type        = string
}




#ec2 instances
variable "ec2_post_install_script" {
  type    = string
  default = "IyEvYmluL2Jhc2ggLXgKZXhlYyA+ID4odGVlIC92YXIvbG9nL3VzZXItZGF0YS5sb2d8bG9nZ2VyIC10IHVzZXItZGF0YSAtcyAyPi9kZXYvY29uc29sZSkgMj4mMXMKcmVwb19ob3N0PSJyZXBvdXNlcjpyZXBvcGFzc3dvcmRAcmVwby5kYWwuaW90MS5jb206OTQ0MyIKI0dyYWIgcG9zdCBpbnN0YWxsIHNjcmlwdCBhbmQgcnVuCiNpbnNpZ2h0cy1jbGllbnQgLS1yZWdpc3RlcgpkbmYgaW5zdGFsbCB3Z2V0IC15Cgp3Z2V0IGh0dHBzOi8vJHtyZXBvX2hvc3R9L2F3cy9kZXBsb3ltZW50cy9zeW5pdmVyc2UvcG9zdC1pbnN0YWxsLXNjcmlwdC5zaCAtTyAvdG1wL3Bvc3QtaW5zdGFsbC1zY3JpcHQuc2gKY2htb2QgK3ggL3RtcC9wb3N0LWluc3RhbGwtc2NyaXB0LnNoCmJhc2ggL3RtcC9wb3N0LWluc3RhbGwtc2NyaXB0LnNo"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t2.medium"
}


#ec2 interface private ip's 

variable "app_gw_az1_ip_address" {
  description = "Ip Address for App GW Interface for az1r (ss7 license need mac to stay the same)"
  type        = string
  default     = "10.200.0.50"
}

variable "app_gw_az2_ip_address" {
  description = "Ip Address for App GW Interface for az2 (ss7 license need mac to stay the same)"
  type        = string
  default     = "10.200.1.50"
}

variable "app_gw_az3_ip_address" {
  description = "Ip Address for App GW Interface for az3 (ss7 license need mac to stay the same)"
  type        = string
  default     = "10.200.2.50"
}

variable "oam_az1_ip_address" {
  description = "Ip Address for oam ec2 node (make sure its with in the subnet size)"
  type        = string
  default     = "10.200.0.20"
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
variable "carrier_group_device_list_table_name" {
  description = "Table name for CarrierGroupDeviceList"
  type        = string
  default     = "CarrierGroupDeviceList"
}

variable "carrier_group_device_list_table_billing_mode" {
  description = "billing mode PROVISIONED or PAY_PER_REQUEST"
  type        = string
  default     = "PAY_PER_REQUEST"
}

variable "group_device_list_table_name" {
  description = "Table name for GroupDeviceList"
  type        = string
  default     = "GroupDeviceList"
}

variable "group_device_list_table_billing_mode" {
  description = "billing mode PROVISIONED or PAY_PER_REQUEST"
  type        = string
  default     = "PAY_PER_REQUEST"
}

variable "sms_iwf_sessions_table_name" {
  description = "Table name for SmsIwfSessions"
  type        = string
  default     = "SmsIwfSessions"
}

variable "sms_iwf_sessions_table_billing_mode" {
  description = "billing mode PROVISIONED or PAY_PER_REQUEST"
  type        = string
  default     = "PAY_PER_REQUEST"
}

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
