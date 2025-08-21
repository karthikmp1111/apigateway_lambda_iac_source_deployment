# resource "aws_api_gateway_resource" "generate_otp_resource" {
#   rest_api_id = aws_api_gateway_rest_api.user_api.id
#   parent_id   = aws_api_gateway_rest_api.user_api.root_resource_id
#   path_part   = "generate-otp"
# }

# data "archive_file" "generate_otp_lambda_zip" {
#   count       = length(var.methods_generate_otp)
#   type        = "zip"
#   source_dir  = "${path.module}/../lambda/generate_otp_${lower(var.methods_generate_otp[count.index])}"
#   output_path = "${path.module}/../lambda/generate_otp_${lower(var.methods_generate_otp[count.index])}.zip"
# }

# resource "aws_lambda_function" "generate_otp_lambda" {
#   count            = length(var.methods_generate_otp)
#   function_name    = "${var.env}_generate_otp_${lower(var.methods_generate_otp[count.index])}_lambda"
#   handler          = "main.lambda_handler"
#   runtime          = "python3.12"
#   filename         = data.archive_file.generate_otp_lambda_zip[count.index].output_path
#   source_code_hash = data.archive_file.generate_otp_lambda_zip[count.index].output_base64sha256
#   role             = aws_iam_role.lambda_exec_role.arn
# }

# resource "aws_api_gateway_method" "generate_otp_method" {
#   count         = length(var.methods_generate_otp)
#   rest_api_id   = aws_api_gateway_rest_api.user_api.id
#   resource_id   = aws_api_gateway_resource.generate_otp_resource.id
#   http_method   = var.methods_generate_otp[count.index]
#   authorization = "NONE"
# }

# resource "aws_api_gateway_integration" "generate_otp_integration" {
#   count                   = length(var.methods_generate_otp)
#   rest_api_id             = aws_api_gateway_rest_api.user_api.id
#   resource_id             = aws_api_gateway_resource.generate_otp_resource.id
#   http_method             = aws_api_gateway_method.generate_otp_method[count.index].http_method
#   integration_http_method = "POST"
#   type                    = "AWS_PROXY"
#   uri                     = aws_lambda_function.generate_otp_lambda[count.index].invoke_arn
# }

# resource "aws_lambda_permission" "generate_otp_permission" {
#   count         = length(var.methods_generate_otp)
#   statement_id  = "AllowAPIGatewayInvokeGenerateOtp${var.methods_generate_otp[count.index]}"
#   action        = "lambda:InvokeFunction"
#   function_name = aws_lambda_function.generate_otp_lambda[count.index].function_name
#   principal     = "apigateway.amazonaws.com"
#   source_arn    = "${aws_api_gateway_rest_api.user_api.execution_arn}/*/${var.methods_generate_otp[count.index]}/generate-otp"
# }



# API Gateway Resource
resource "aws_api_gateway_resource" "generate_otp_resource" {
  rest_api_id = aws_api_gateway_rest_api.user_api.id
  parent_id   = aws_api_gateway_rest_api.user_api.root_resource_id
  path_part   = "generate-otp"
}

# Lambda function(s) from S3
resource "aws_lambda_function" "generate_otp_lambda" {
  count         = length(var.methods_generate_otp)
  function_name = "${var.env}_generate_otp_${lower(var.methods_generate_otp[count.index])}_lambda"
  handler       = "main.lambda_handler"
  runtime       = "python3.12"

  # Pull from S3 instead of local ZIP
  s3_bucket = var.lambda_artifact_bucket
  s3_key    = "${var.env}/generate_otp_${lower(var.methods_generate_otp[count.index])}.zip"

  role = aws_iam_role.lambda_exec_role.arn
}

# API Gateway Methods
resource "aws_api_gateway_method" "generate_otp_method" {
  count         = length(var.methods_generate_otp)
  rest_api_id   = aws_api_gateway_rest_api.user_api.id
  resource_id   = aws_api_gateway_resource.generate_otp_resource.id
  http_method   = var.methods_generate_otp[count.index]
  authorization = "NONE"
}

# API Gateway Integration with Lambda
resource "aws_api_gateway_integration" "generate_otp_integration" {
  count                   = length(var.methods_generate_otp)
  rest_api_id             = aws_api_gateway_rest_api.user_api.id
  resource_id             = aws_api_gateway_resource.generate_otp_resource.id
  http_method             = aws_api_gateway_method.generate_otp_method[count.index].http_method
  integration_http_method = "POST"
  type                    = "AWS_PROXY"
  uri                     = aws_lambda_function.generate_otp_lambda[count.index].invoke_arn
}

# Lambda Permission for API Gateway
resource "aws_lambda_permission" "generate_otp_permission" {
  count         = length(var.methods_generate_otp)
  statement_id  = "AllowAPIGatewayInvokeGenerateOtp${var.methods_generate_otp[count.index]}"
  action        = "lambda:InvokeFunction"
  function_name = aws_lambda_function.generate_otp_lambda[count.index].function_name
  principal     = "apigateway.amazonaws.com"
  source_arn    = "${aws_api_gateway_rest_api.user_api.execution_arn}/*/${var.methods_generate_otp[count.index]}/generate-otp"
}
