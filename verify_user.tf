# # API Gateway Resource
# resource "aws_api_gateway_resource" "verify_user_resource" {
#   rest_api_id = aws_api_gateway_rest_api.user_api.id
#   parent_id   = aws_api_gateway_rest_api.user_api.root_resource_id
#   path_part   = "verify-user"
# }

# # Package Lambda per Method
# data "archive_file" "verify_user_lambda_zip" {
#   count       = length(var.methods_verify_user)
#   type        = "zip"
#   source_dir  = "${path.module}/../lambda/verify_user_${lower(var.methods_verify_user[count.index])}"
#   output_path = "${path.module}/../lambda/verify_user_${lower(var.methods_verify_user[count.index])}.zip"
# }

# resource "aws_lambda_function" "verify_user_lambda" {
#   count             = length(var.methods_verify_user)
#   function_name     = "${var.env}_verify_user_${lower(var.methods_verify_user[count.index])}_lambda"
#   handler           = "main.lambda_handler"
#   runtime           = "python3.12"
#   filename          = data.archive_file.verify_user_lambda_zip[count.index].output_path
#   source_code_hash  = data.archive_file.verify_user_lambda_zip[count.index].output_base64sha256
#   role              = aws_iam_role.lambda_exec_role.arn
# }

# # API Gateway Method + Integration
# resource "aws_api_gateway_method" "verify_user_method" {
#   count         = length(var.methods_verify_user)
#   rest_api_id   = aws_api_gateway_rest_api.user_api.id
#   resource_id   = aws_api_gateway_resource.verify_user_resource.id
#   http_method   = var.methods_verify_user[count.index]
#   authorization = "NONE"
# }

# resource "aws_api_gateway_integration" "verify_user_integration" {
#   count                   = length(var.methods_verify_user)
#   rest_api_id             = aws_api_gateway_rest_api.user_api.id
#   resource_id             = aws_api_gateway_resource.verify_user_resource.id
#   http_method             = aws_api_gateway_method.verify_user_method[count.index].http_method
#   integration_http_method = "POST"
#   type                    = "AWS_PROXY"
#   uri                     = aws_lambda_function.verify_user_lambda[count.index].invoke_arn
# }

# # Lambda Permissions
# resource "aws_lambda_permission" "verify_user_permission" {
#   count         = length(var.methods_verify_user)
#   statement_id  = "AllowAPIGatewayInvokeVerifyUser${var.methods_verify_user[count.index]}"
#   action        = "lambda:InvokeFunction"
#   function_name = aws_lambda_function.verify_user_lambda[count.index].function_name
#   principal     = "apigateway.amazonaws.com"
#   source_arn    = "${aws_api_gateway_rest_api.user_api.execution_arn}/*/${var.methods_verify_user[count.index]}/verify-user"
# }


# API Gateway Resource
resource "aws_api_gateway_resource" "verify_user_resource" {
  rest_api_id = aws_api_gateway_rest_api.user_api.id
  parent_id   = aws_api_gateway_rest_api.user_api.root_resource_id
  path_part   = "verify-user"
}

# Lambda function from S3
resource "aws_lambda_function" "verify_user_lambda" {
  count         = length(var.methods_verify_user)
  function_name = "${var.env}_verify_user_${lower(var.methods_verify_user[count.index])}_lambda"
  handler       = "main.lambda_handler"
  runtime       = "python3.12"

  # Pull from S3
  s3_bucket = var.lambda_artifact_bucket
  s3_key    = "${var.env}/verify_user_${lower(var.methods_verify_user[count.index])}.zip"

  role = aws_iam_role.lambda_exec_role.arn
}

# API Gateway Method
resource "aws_api_gateway_method" "verify_user_method" {
  count         = length(var.methods_verify_user)
  rest_api_id   = aws_api_gateway_rest_api.user_api.id
  resource_id   = aws_api_gateway_resource.verify_user_resource.id
  http_method   = var.methods_verify_user[count.index]
  authorization = "NONE"
}

# API Gateway Integration
resource "aws_api_gateway_integration" "verify_user_integration" {
  count                   = length(var.methods_verify_user)
  rest_api_id             = aws_api_gateway_rest_api.user_api.id
  resource_id             = aws_api_gateway_resource.verify_user_resource.id
  http_method             = aws_api_gateway_method.verify_user_method[count.index].http_method
  integration_http_method = "POST"
  type                    = "AWS_PROXY"
  uri                     = aws_lambda_function.verify_user_lambda[count.index].invoke_arn
}

# Lambda Permission
resource "aws_lambda_permission" "verify_user_permission" {
  count         = length(var.methods_verify_user)
  statement_id  = "AllowAPIGatewayInvokeVerifyUser${var.methods_verify_user[count.index]}"
  action        = "lambda:InvokeFunction"
  function_name = aws_lambda_function.verify_user_lambda[count.index].function_name
  principal     = "apigateway.amazonaws.com"
  source_arn    = "${aws_api_gateway_rest_api.user_api.execution_arn}/*/${var.methods_verify_user[count.index]}/verify-user"
}
