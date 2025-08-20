/*#IAM Role for Lambda rotation in secret manager 
#Only use when secret manager rotation is needed 

resource "aws_iam_role" "lambda_execution_role" {
  name               = "lambda_execution_role"
  assume_role_policy = <<EOF
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Effect": "Allow",
      "Principal": {
        "Service": "lambda.amazonaws.com"
      },
      "Action": "sts:AssumeRole"
    }
  ]
}
EOF

  // Attach policies as needed for your Lambda function
}

resource "aws_lambda_permission" "allow_RDSsecrets_manager" {
  statement_id  = "AllowExecutionFromRDSSecretsManager"
  action        = "lambda:InvokeFunction"
  function_name = aws_lambda_function.RDSsecret_rotation_lambda.function_name
  principal     = "secretsmanager.amazonaws.com"
}

resource "aws_lambda_permission" "allow_AppRDSsecrets_manager" {
  statement_id  = "AllowExecutionFromAppRDSecretsManager"
  action        = "lambda:InvokeFunction"
  function_name = aws_lambda_function.AppRDSsecret_rotation_lambda.function_name
  principal     = "secretsmanager.amazonaws.com"
}
*/


# IAM Role for EC2 instances
resource "aws_iam_role" "ec2_role" {
  name = "#nametechnologies-ec2-role"
  assume_role_policy = jsonencode({
    Version = "2012-10-17",
    Statement = [{
      Effect    = "Allow",
      Principal = { Service = "ec2.amazonaws.com" },
      Action    = "sts:AssumeRole"
    }]
  })

  force_detach_policies = true

  # Attach managed policies for common EC2 permissions
  managed_policy_arns = [
    "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore",
    "arn:aws:iam::aws:policy/AmazonSSMFullAccess",
    "arn:aws:iam::aws:policy/AmazonSSMPatchAssociation",
    "arn:aws:iam::aws:policy/CloudWatchAgentServerPolicy",
    #"arn:aws:iam::${data.aws_caller_identity.current.account_id}:policy/SYN-CrowdstrikeSensorAccess"
  ]

  # First inline policy
  inline_policy {
    name = "EmbeddedInlinePolicy"
    policy = jsonencode({
      Version = "2012-10-17",
      Statement = [
        {
          Sid    = "#nametechnologiesstageec2sid1",
          Effect = "Allow",
          Action = [
            "secretsmanager:GetRandomPassword",
            "secretsmanager:GetResourcePolicy",
            "secretsmanager:GetSecretValue",
            "secretsmanager:DescribeSecret",
            "secretsmanager:ListSecretVersionIds"
          ],
          Resource = [
            "arn:aws:secretsmanager:*:*:secret:RepRDSPasswdSecret-*",
            "arn:aws:secretsmanager:*:*:secret:AppRDSPasswdSecret-*"
          ]
        },
        {
          Sid      = "#nametecnologiesuc2sid2",
          Effect   = "Allow",
          Action   = "ec2:DescribeTags",
          Resource = "*"
        },
        {
          Sid    = "#nametechnologiesCustomResourcesSid2",
          Effect = "Allow",
          Action = [
            "s3:GetEncryptionConfiguration"
          ],
          Resource = "*"
        }
      ]
    })
  }

  # Second inline policy
  inline_policy {
    name = "EmbeddedInlinePolicy2"
    policy = jsonencode({
      Version = "2012-10-17",
      Statement = [
        {
          Sid    = "#nametechnologiesMksSid1",
          Effect = "Allow",
          Action = [
            "kafka-cluster:Connect",
            "kafka-cluster:DescribeCluster"
          ],
          Resource = "arn:aws:kafka:*:${data.aws_caller_identity.current.account_id}:cluster/#name-msk-*"
        },
        {
          Sid    = "#nametechnologiesMksSid2",
          Effect = "Allow",
          Action = [
            "kafka-cluster:*Topic*",
            "kafka-cluster:WriteData",
            "kafka-cluster:ReadData"
          ],
          Resource = "arn:aws:kafka:*:${data.aws_caller_identity.current.account_id}:topic/#name-msk-*-#name-msg-gateway-event"
        },
        {
          Sid    = "#nametechnologiesEksClusterAccess",
          Effect = "Allow",
          Action = [
            "eks:DescribeNodegroup",
            "eks:AccessKubernetesApi",
            "eks:DescribeCluster"
          ],
          Resource = "arn:aws:eks:*:${data.aws_caller_identity.current.account_id}:cluster/msg-*-cluster"
        },
        {
          Sid    = "#nametechnologiesDynamoDBTableAccess",
          Effect = "Allow",
          Action = [
            "dynamodb:BatchGetItem",
            "dynamodb:BatchWriteItem",
            "dynamodb:ConditionCheckItem",
            "dynamodb:PutItem",
            "dynamodb:DescribeTable",
            "dynamodb:Delete*",
            "dynamodb:Get*",
            "dynamodb:Scan",
            "dynamodb:Query",
            "dynamodb:UpdateItem"
          ],
          Resource = [
            "arn:aws:dynamodb:*:${data.aws_caller_identity.current.account_id}:table/CarrierGroupDeviceList",
            "arn:aws:dynamodb:*:${data.aws_caller_identity.current.account_id}:table/GroupDeviceList",
            "arn:aws:dynamodb:*:${data.aws_caller_identity.current.account_id}:table/SmsIwfSessions",
            "arn:aws:dynamodb:*:${data.aws_caller_identity.current.account_id}:table/SmsIwfMessages",
            "arn:aws:dynamodb:*:${data.aws_caller_identity.current.account_id}:table/AllowedList",
            "arn:aws:dynamodb:*:${data.aws_caller_identity.current.account_id}:table/WebhookConfigs"
          ]
        },
        {
          Sid    = "#nametechnologiesDynamoDBIndexAndStreamAccess",
          Effect = "Allow",
          Action = [
            "dynamodb:GetShardIterator",
            "dynamodb:Scan",
            "dynamodb:Query",
            "dynamodb:DescribeStream",
            "dynamodb:GetRecords",
            "dynamodb:ListStreams"
          ],
          Resource = [
            "arn:aws:dynamodb:*:${data.aws_caller_identity.current.account_id}:table/CarrierGroupDeviceList/index/*",
            "arn:aws:dynamodb:*:${data.aws_caller_identity.current.account_id}:table/CarrierGroupDeviceList/stream/*",
            "arn:aws:dynamodb:*:${data.aws_caller_identity.current.account_id}:table/GroupDeviceList/index/*",
            "arn:aws:dynamodb:*:${data.aws_caller_identity.current.account_id}:table/GroupDeviceList/stream/*",
            "arn:aws:dynamodb:*:${data.aws_caller_identity.current.account_id}:table/SmsIwfSessions/index/*",
            "arn:aws:dynamodb:*:${data.aws_caller_identity.current.account_id}:table/SmsIwfSessions/stream/*",
            "arn:aws:dynamodb:*:${data.aws_caller_identity.current.account_id}:table/SmsIwfMessages/index/*",
            "arn:aws:dynamodb:*:${data.aws_caller_identity.current.account_id}:table/SmsIwfMessages/stream/*",
            "arn:aws:dynamodb:*:${data.aws_caller_identity.current.account_id}:table/AllowedList/index/*",
            "arn:aws:dynamodb:*:${data.aws_caller_identity.current.account_id}:table/AllowedList/stream/*",
            "arn:aws:dynamodb:*:${data.aws_caller_identity.current.account_id}:table/WebhookConfigs/index/*",
            "arn:aws:dynamodb:*:${data.aws_caller_identity.current.account_id}:table/WebhookConfigs/stream/*"
          ]
        },
        {
          Sid    = "#nametechnologiesDynamoDBDescribeLimitsAccess",
          Effect = "Allow",
          Action = [
            "dynamodb:DescribeLimits"
          ],
          Resource = [
            "arn:aws:dynamodb:*:${data.aws_caller_identity.current.account_id}:table/CarrierGroupDeviceList/index/*",
            "arn:aws:dynamodb:*:${data.aws_caller_identity.current.account_id}:table/CarrierGroupDeviceList",
            "arn:aws:dynamodb:*:${data.aws_caller_identity.current.account_id}:table/GroupDeviceList/index/*",
            "arn:aws:dynamodb:*:${data.aws_caller_identity.current.account_id}:table/GroupDeviceList",
            "arn:aws:dynamodb:*:${data.aws_caller_identity.current.account_id}:table/SmsIwfSessions/index/*",
            "arn:aws:dynamodb:*:${data.aws_caller_identity.current.account_id}:table/SmsIwfSessions",
            "arn:aws:dynamodb:*:${data.aws_caller_identity.current.account_id}:table/SmsIwfMessages/index/*",
            "arn:aws:dynamodb:*:${data.aws_caller_identity.current.account_id}:table/SmsIwfMessages",
            "arn:aws:dynamodb:*:${data.aws_caller_identity.current.account_id}:table/AllowedList/index/*",
            "arn:aws:dynamodb:*:${data.aws_caller_identity.current.account_id}:table/AllowedList",
            "arn:aws:dynamodb:*:${data.aws_caller_identity.current.account_id}:table/WebhookConfigs/index/*",
            "arn:aws:dynamodb:*:${data.aws_caller_identity.current.account_id}:table/WebhookConfigs"
          ]
        },
        {
          Sid    = "#nametechnologiesCloudWatchLogAccess",
          Effect = "Allow",
          Action = [
            "logs:FilterLogEvents",
            "logs:GetLogEvents",
            "logs:GetLogRecord",
            "logs:GetQueryResults",
            "logs:PutQueryDefinition",
            "logs:StartQuery",
            "logs:StartLiveTail",
            "logs:StopLiveTail",
            "logs:StopQuery"
          ],
          Resource = [
            "arn:aws:logs:*:${data.aws_caller_identity.current.account_id}:log-group:messaging-syn-cw-logging:*",
            "arn:aws:logs:*:${data.aws_caller_identity.current.account_id}:log-group:/aws/containerinsights/msg-*-cluster/application/*msg-gateway*:*"
          ]
        }
      ]
    })
  }
}

# Instance profile to associate with EC2 instances
resource "aws_iam_instance_profile" "ec2_instance_profile" {
  name = "#nametechnologies-ec2-profile"
  role = aws_iam_role.ec2_role.name
}

