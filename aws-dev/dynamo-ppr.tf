resource "aws_dynamodb_table" "sms_iwf_sessions" {
  name         = "SmsIwfSessions"
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "sessionId"

  attribute {
    name = "sessionId"
    type = "S"
  }

  attribute {
    name = "keyContextId"
    type = "S"
  }

  attribute {
    name = "imsi"
    type = "S"
  }

  attribute {
    name = "msisdn"
    type = "S"
  }

  attribute {
    name = "state"
    type = "S"
  }

  global_secondary_index {
    name               = "GSI-keyContextId"
    hash_key           = "keyContextId"
    projection_type    = "INCLUDE"
    non_key_attributes = ["imsi", "msisdn", "state"]
  }

  global_secondary_index {
    name               = "GSI-imsi"
    hash_key           = "imsi"
    projection_type    = "ALL"
    non_key_attributes = [] # No non-key attributes for this index
  }

  global_secondary_index {
    name               = "GSI-msisdn"
    hash_key           = "msisdn"
    projection_type    = "ALL"
    non_key_attributes = [] # No non-key attributes for this index 
  }

  global_secondary_index {
    name               = "GSI-state"
    hash_key           = "state"
    projection_type    = "ALL"
    non_key_attributes = [] # No non-key attributes for this index 
  }
}



resource "aws_dynamodb_table" "carrier_group_device_list" {
  name         = "CarrierGroupDeviceList"
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "entryId"
  range_key    = "groupName"

  attribute {
    name = "entryId"
    type = "S"
  }

  attribute {
    name = "groupName"
    type = "S"
  }

  global_secondary_index {
    name            = "groupName-entryId-index"
    hash_key        = "groupName"
    range_key       = "entryId"
    projection_type = "ALL"
  }

  global_secondary_index {
    name               = "groupName-index"
    hash_key           = "groupName"
    projection_type    = "ALL"
    non_key_attributes = [] # No non-key attributes for this index 
  }
}


resource "aws_dynamodb_table" "group_device_list" {
  name         = "GroupDeviceList"
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "msisdn"
  range_key    = "groupName"

  attribute {
    name = "msisdn"
    type = "S"
  }

  attribute {
    name = "groupName"
    type = "S"
  }

  attribute {
    name = "imsi"
    type = "S"
  }
  global_secondary_index {
    name            = "imsi-groupName-index"
    hash_key        = "imsi"
    range_key       = "groupName"
    projection_type = "ALL"
  }
}



/*#Create global AllowedList table

resource "aws_dynamodb_table" "allowed_list" {
  name             = var.allowed_list_table_name
  billing_mode     = var.allowed_list_table_billing_mode
  hash_key         = "msisdn"
  stream_enabled   = true
  stream_view_type = "NEW_AND_OLD_IMAGES"

  attribute {
    name = "msisdn"
    type = "S"
  }
}

resource "aws_dynamodb_table" "allowed_list2" {
  provider         = aws.replica
  name             = var.allowed_list_table_name
  billing_mode     = var.allowed_list_table_billing_mode
  hash_key         = "msisdn"
  stream_enabled   = true
  stream_view_type = "NEW_AND_OLD_IMAGES"

  attribute {
    name = "msisdn"
    type = "S"
  }
}

resource "aws_dynamodb_global_table" "Global_allowed_list" {
  name = "AllowedList"
  depends_on = [
    aws_dynamodb_table.allowed_list,
    aws_dynamodb_table.allowed_list2,
  ]

  replica {
    region_name = "us-west-1"
  }

  replica {
    region_name = "us-east-2"
  }

}*/


#Create global sms iwf messages table
resource "aws_dynamodb_table" "sms_iwf_messages" {
  name             = var.sms_iwf_messages_table_name
  billing_mode     = var.sms_iwf_messages_table_billing_mode
  hash_key         = "iwfMsgId"
  stream_enabled   = true
  stream_view_type = "NEW_AND_OLD_IMAGES"

  attribute {
    name = "iwfMsgId"
    type = "S"
  }


  attribute {
    name = "msgId"
    type = "S"
  }

  global_secondary_index {
    name            = "GSI-msgId"
    hash_key        = "msgId"
    projection_type = "ALL"
  }

  ttl {
    attribute_name = "aws_dynamodb_table.sms_iwf_messages"
    enabled        = true
  }
}

resource "aws_dynamodb_table" "sms_iwf_messages2" {
  provider         = aws.replica
  name             = var.sms_iwf_messages_table_name
  billing_mode     = var.sms_iwf_messages_table_billing_mode
  hash_key         = "iwfMsgId"
  stream_enabled   = true
  stream_view_type = "NEW_AND_OLD_IMAGES"

  attribute {
    name = "iwfMsgId"
    type = "S"
  }

  attribute {
    name = "msgId"
    type = "S"
  }

  global_secondary_index {
    name            = "GSI-msgId"
    hash_key        = "msgId"
    projection_type = "ALL"
  }

  ttl {
    attribute_name = "aws_dynamodb_table.sms_iwf_messages2"
    enabled        = true
  }
}

resource "aws_dynamodb_global_table" "Global_sms_iwf" {
  name = "SmsIwfMessages"
  depends_on = [
    aws_dynamodb_table.sms_iwf_messages,
    aws_dynamodb_table.sms_iwf_messages2
  ]

  replica {
    region_name = "us-west-1"
  }

  replica {
    region_name = "us-east-2"
  }

}


#Create global webhook_configs table
resource "aws_dynamodb_table" "webhook_configs" {
  name             = var.webhook_configs_table_name
  billing_mode     = var.webhook_configs_table_billing_mode
  hash_key         = "keyContextId"
  stream_enabled   = true
  stream_view_type = "NEW_AND_OLD_IMAGES"

  attribute {
    name = "keyContextId"
    type = "S"
  }

  attribute {
    name = "index"
    type = "S"
  }


  global_secondary_index {
    name            = "GSI-index"
    hash_key        = "index"
    projection_type = "ALL"
  }
}

resource "aws_dynamodb_table" "webhook_configs2" {
  provider         = aws.replica
  name             = var.webhook_configs_table_name
  billing_mode     = var.webhook_configs_table_billing_mode
  hash_key         = "keyContextId"
  stream_enabled   = true
  stream_view_type = "NEW_AND_OLD_IMAGES"

  attribute {
    name = "keyContextId"
    type = "S"
  }

  attribute {
    name = "index"
    type = "S"
  }


  global_secondary_index {
    name            = "GSI-index"
    hash_key        = "index"
    projection_type = "ALL"
  }
}

resource "aws_dynamodb_global_table" "Global_webhook_configs" {
  name = "WebhookConfigs"
  depends_on = [
    aws_dynamodb_table.webhook_configs,
    aws_dynamodb_table.webhook_configs2,
  ]

  replica {
    region_name = "us-west-1"
  }

  replica {
    region_name = "us-east-2"
  }

}
