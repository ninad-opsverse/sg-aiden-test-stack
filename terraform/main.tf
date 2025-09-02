module "stackgen_1f36fa0f-5b99-5b06-8bd9-7a931977b75c" {
  source            = "./modules/aws_cloudwatch_log_group"
  name              = "/aws/lambda/stackgen_db1c9a-function"
  retention_in_days = "7"
  tags              = {}
}

module "stackgen_3bd6edd0-a34b-51dc-a82c-3df46c79562b" {
  source            = "./modules/aws_cloudwatch_log_group"
  name              = "/aws/lambda/stackgen_8476f1-function"
  retention_in_days = 7
  tags              = {}
}

module "stackgen_3f95e2a2-4525-4179-83a1-22285df1ad1d" {
  source             = "./modules/aws_iam_role"
  assume_role_policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Effect\":\"Allow\",\"Principal\":{\"AWS\":\"arn:aws:iam::123456789012:root\"},\"Action\":\"sts:AssumeRole\"}]}"
  tags               = null
}

module "stackgen_4c33e8ff-5f58-5887-be8a-c5d5fffac723" {
  source                = "./modules/aws_iam_role"
  assume_role_policy    = "{\n\t\t\"Version\": \"2012-10-17\",\n\t\t\"Statement\":[{\n\t\t\t\t\"Action\": \"sts:AssumeRole\",\n\t\t\t\t\"Effect\": \"Allow\",\n\t\t\t\t\"Principal\": {\n\t\t\t\t\t\"Service\": \"lambda.amazonaws.com\"\n\t\t\t\t}\n\t\t\t}]\n\t}"
  description           = null
  force_detach_policies = true
  inline_policy         = []
  max_session_duration  = null
  name                  = "stackgen_db1c9a-role"
  path                  = null
  permissions_boundary  = null
  tags                  = null
}

module "stackgen_81f10884-0aa2-4204-b0ec-b1cc65112efc" {
  source                                   = "./modules/aws_sns_topic"
  application_failure_feedback_role_arn    = null
  application_success_feedback_role_arn    = null
  application_success_feedback_sample_rate = null
  content_based_deduplication              = null
  delivery_policy                          = null
  display_name                             = null
  fifo_topic                               = null
  firehose_failure_feedback_role_arn       = null
  firehose_success_feedback_role_arn       = null
  firehose_success_feedback_sample_rate    = null
  http_failure_feedback_role_arn           = null
  http_success_feedback_role_arn           = null
  http_success_feedback_sample_rate        = null
  kms_master_key_id                        = null
  lambda_failure_feedback_role_arn         = null
  lambda_success_feedback_role_arn         = null
  lambda_success_feedback_sample_rate      = null
  name                                     = null
  signature_version                        = null
  sqs_failure_feedback_role_arn            = null
  sqs_success_feedback_role_arn            = null
  sqs_success_feedback_sample_rate         = null
  tags                                     = null
  tracing_config                           = null
}

module "stackgen_904a17fd-434d-57c9-850e-506c62ea646c" {
  source                = "./modules/aws_lambda"
  architecture          = "x86_64"
  authorization_type    = "NONE"
  cors                  = []
  create_function_url   = false
  description           = null
  environment_variables = {}
  event_source_arn      = null
  event_source_mapping  = []
  filename              = null
  function_name         = "stackgen_db1c9a-function"
  handler               = "main.lambda_handler"
  image_uri             = null
  log_format            = null
  log_group_name        = module.stackgen_1f36fa0f-5b99-5b06-8bd9-7a931977b75c.name
  memory_size           = 128
  role                  = module.stackgen_4c33e8ff-5f58-5887-be8a-c5d5fffac723.arn
  runtime               = "python3.8"
  s3_bucket             = null
  s3_key                = null
  s3_object_version     = null
  system_log_level      = null
  tags                  = null
  timeout               = 3
}

module "stackgen_cb12833f-3c40-4ab9-a239-de29b387755c" {
  source    = "./modules/aws_iam_role_policy"
  name      = "Writer-stackgen_1cf5d5"
  policy    = "{\n  \"Version\": \"2012-10-17\",\n  \"Statement\": [\n    {\n      \"Sid\": \"CloudwatchLogGroup1f36fa0f5b995b068bd97a931977b75c0\",\n      \"Action\": [\n        \"logs:CreateLogGroup\"\n      ],\n      \"Effect\": \"Allow\",\n      \"Resource\": [\n        \"${module.stackgen_1f36fa0f-5b99-5b06-8bd9-7a931977b75c.arn}\"\n      ]\n    },\n    {\n      \"Sid\": \"CloudwatchLogGroup1f36fa0f5b995b068bd97a931977b75c1\",\n      \"Action\": [\n        \"logs:CreateLogStream\",\n        \"logs:PutLogEvents\"\n      ],\n      \"Effect\": \"Allow\",\n      \"Resource\": [\n        \"${module.stackgen_1f36fa0f-5b99-5b06-8bd9-7a931977b75c.arn}:*\"\n      ]\n    }\n  ]\n}"
  role      = module.stackgen_4c33e8ff-5f58-5887-be8a-c5d5fffac723.name
  role_type = "Writer"
}

module "stackgen_debf087e-592e-4af1-b223-44ca6e59cfda" {
  source    = "./modules/aws_iam_role_policy"
  name      = "Writer-stackgen_2570ae"
  policy    = "{\n  \"Version\": \"2012-10-17\",\n  \"Statement\": [\n    {\n      \"Sid\": \"CloudwatchLogGroup3bd6edd0a34b51dca82c3df46c79562b0\",\n      \"Action\": [\n        \"logs:CreateLogGroup\"\n      ],\n      \"Effect\": \"Allow\",\n      \"Resource\": [\n        \"${module.stackgen_3bd6edd0-a34b-51dc-a82c-3df46c79562b.arn}\"\n      ]\n    },\n    {\n      \"Sid\": \"CloudwatchLogGroup3bd6edd0a34b51dca82c3df46c79562b1\",\n      \"Action\": [\n        \"logs:CreateLogStream\",\n        \"logs:PutLogEvents\"\n      ],\n      \"Effect\": \"Allow\",\n      \"Resource\": [\n        \"${module.stackgen_3bd6edd0-a34b-51dc-a82c-3df46c79562b.arn}:*\"\n      ]\n    }\n  ]\n}"
  role      = module.stackgen_fcb5338a-2a76-5368-b777-afb4b678ce03.name
  role_type = "Writer"
}

module "stackgen_f27923da-39a6-5a6d-8b62-180251a7a1b3" {
  source                = "./modules/aws_lambda"
  architecture          = "x86_64"
  authorization_type    = "NONE"
  cors                  = []
  create_function_url   = false
  description           = null
  environment_variables = {}
  event_source_arn      = null
  event_source_mapping  = []
  filename              = null
  function_name         = "stackgen_8476f1-function"
  handler               = "main.lambda_handler"
  image_uri             = null
  log_format            = null
  log_group_name        = module.stackgen_3bd6edd0-a34b-51dc-a82c-3df46c79562b.name
  memory_size           = 128
  role                  = module.stackgen_fcb5338a-2a76-5368-b777-afb4b678ce03.arn
  runtime               = "python3.8"
  s3_bucket             = null
  s3_key                = null
  s3_object_version     = null
  system_log_level      = null
  tags                  = null
  timeout               = 3
}

module "stackgen_fcb5338a-2a76-5368-b777-afb4b678ce03" {
  source                = "./modules/aws_iam_role"
  assume_role_policy    = "{\n\t\t\"Version\": \"2012-10-17\",\n\t\t\"Statement\":[{\n\t\t\t\t\"Action\": \"sts:AssumeRole\",\n\t\t\t\t\"Effect\": \"Allow\",\n\t\t\t\t\"Principal\": {\n\t\t\t\t\t\"Service\": \"lambda.amazonaws.com\"\n\t\t\t\t}\n\t\t\t}]\n\t}"
  description           = null
  force_detach_policies = true
  inline_policy         = []
  max_session_duration  = null
  name                  = "stackgen_8476f1-role"
  path                  = null
  permissions_boundary  = null
  tags                  = null
}

