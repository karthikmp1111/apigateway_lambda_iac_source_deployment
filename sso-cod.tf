# resource "aws_api_gateway_resource" "sso_code_resource" {
#   rest_api_id = aws_api_gateway_rest_api.user_api.id
#   parent_id   = aws_api_gateway_rest_api.user_api.root_resource_id
#   path_part   = "sso-code"
# }

# # Package Lambda zip files for each method (OPTIONS, POST)
# data "archive_file" "sso_code_lambda_zip" {
#   count       = length(var.methods_sso_code)
#   type        = "zip"
#   source_dir  = "${path.module}/../lambda/sso_code_${lower(var.methods_sso_code[count.index])}"
#   output_path = "${path.module}/../lambda/sso_code_${lower(var.methods_sso_code[count.index])}.zip"
# }

# # Create Lambda functions for each method
# resource "aws_lambda_function" "sso_code_lambda" {
#   count             = length(var.methods_sso_code)
#   function_name     = "${var.env}_sso_code_${lower(var.methods_sso_code[count.index])}_lambda"
#   handler           = "main.lambda_handler"
#   runtime           = "python3.9"
#   filename          = data.archive_file.sso_code_lambda_zip[count.index].output_path
#   source_code_hash  = data.archive_file.sso_code_lambda_zip[count.index].output_base64sha256
#   role              = aws_iam_role.lambda_exec_role.arn
# }

# # Create API Gateway methods (OPTIONS, POST) for /sso-code
# resource "aws_api_gateway_method" "sso_code_method" {
#   count         = length(var.methods_sso_code)
#   rest_api_id   = aws_api_gateway_rest_api.user_api.id
#   resource_id   = aws_api_gateway_resource.sso_code_resource.id
#   http_method   = var.methods_sso_code[count.index]
#   authorization = "NONE"
# }

# # Create API Gateway integrations to invoke Lambda
# resource "aws_api_gateway_integration" "sso_code_integration" {
#   count                   = length(var.methods_sso_code)
#   rest_api_id             = aws_api_gateway_rest_api.user_api.id
#   resource_id             = aws_api_gateway_resource.sso_code_resource.id
#   http_method             = aws_api_gateway_method.sso_code_method[count.index].http_method
#   integration_http_method = "POST"
#   type                    = "AWS_PROXY"
#   uri                     = aws_lambda_function.sso_code_lambda[count.index].invoke_arn
# }

# # Allow API Gateway to invoke Lambda functions
# resource "aws_lambda_permission" "sso_code_permission" {
#   count         = length(var.methods_sso_code)
#   statement_id  = "AllowAPIGatewayInvokeSsoCode${var.methods_sso_code[count.index]}"
#   action        = "lambda:InvokeFunction"
#   function_name = aws_lambda_function.sso_code_lambda[count.index].function_name
#   principal     = "apigateway.amazonaws.com"
#   source_arn    = "${aws_api_gateway_rest_api.user_api.execution_arn}/*/${var.methods_sso_code[count.index]}/sso-code"
# }


# API Gateway Resource
resource "aws_api_gateway_resource" "sso_code_resource" {
  rest_api_id = aws_api_gateway_rest_api.user_api.id
  parent_id   = aws_api_gateway_rest_api.user_api.root_resource_id
  path_part   = "sso-code"
}

# Lambda function(s) from S3
resource "aws_lambda_function" "sso_code_lambda" {
  count         = length(var.methods_sso_code)
  function_name = "${var.env}_sso_code_${lower(var.methods_sso_code[count.index])}_lambda"
  handler       = "main.lambda_handler"
  runtime       = "python3.12"

  # Pull from S3 instead of local ZIP
  s3_bucket = var.lambda_artifact_bucket
  s3_key    = "${var.env}/sso_code_${lower(var.methods_sso_code[count.index])}.zip"

  role = aws_iam_role.lambda_exec_role.arn
}

# API Gateway Methods
resource "aws_api_gateway_method" "sso_code_method" {
  count         = length(var.methods_sso_code)
  rest_api_id   = aws_api_gateway_rest_api.user_api.id
  resource_id   = aws_api_gateway_resource.sso_code_resource.id
  http_method   = var.methods_sso_code[count.index]
  authorization = "NONE"
}

# API Gateway Integration with Lambda
resource "aws_api_gateway_integration" "sso_code_integration" {
  count                   = length(var.methods_sso_code)
  rest_api_id             = aws_api_gateway_rest_api.user_api.id
  resource_id             = aws_api_gateway_resource.sso_code_resource.id
  http_method             = aws_api_gateway_method.sso_code_method[count.index].http_method
  integration_http_method = "POST"
  type                    = "AWS_PROXY"
  uri                     = aws_lambda_function.sso_code_lambda[count.index].invoke_arn
}

# Lambda Permission for API Gateway
resource "aws_lambda_permission" "sso_code_permission" {
  count         = length(var.methods_sso_code)
  statement_id  = "AllowAPIGatewayInvokeSsoCode${var.methods_sso_code[count.index]}"
  action        = "lambda:InvokeFunction"
  function_name = aws_lambda_function.sso_code_lambda[count.index].function_name
  principal     = "apigateway.amazonaws.com"
  source_arn    = "${aws_api_gateway_rest_api.user_api.execution_arn}/*/${var.methods_sso_code[count.index]}/sso-code"
}
