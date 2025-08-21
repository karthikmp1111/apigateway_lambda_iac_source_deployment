# # Package Lambda
# data "archive_file" "get_user_lambda_zip" {
#   type        = "zip"
#   source_dir  = "${path.module}/../lambda/get_user"
#   output_path = "${path.module}/../lambda/get_user.zip"
# }

# resource "aws_lambda_function" "get_user_lambda" {
#   function_name    = "${var.env}_get_user_lambda"
#   handler          = "main.lambda_handler"
#   runtime          = "python3.12"
#   filename         = data.archive_file.get_user_lambda_zip.output_path
#   source_code_hash = data.archive_file.get_user_lambda_zip.output_base64sha256
#   role             = aws_iam_role.lambda_exec_role.arn
# }

# # API Gateway Resources
# resource "aws_api_gateway_resource" "user_resource" {
#   rest_api_id = aws_api_gateway_rest_api.user_api.id
#   parent_id   = aws_api_gateway_rest_api.user_api.root_resource_id
#   path_part   = "user"
# }

# resource "aws_api_gateway_resource" "user_userid_resource" {
#   rest_api_id = aws_api_gateway_rest_api.user_api.id
#   parent_id   = aws_api_gateway_resource.user_resource.id
#   path_part   = "{userid}"
# }

# resource "aws_api_gateway_resource" "user_update_resource" {
#   rest_api_id = aws_api_gateway_rest_api.user_api.id
#   parent_id   = aws_api_gateway_resource.user_resource.id
#   path_part   = "update"
# }

# resource "aws_api_gateway_resource" "user_update_userid_resource" {
#   rest_api_id = aws_api_gateway_rest_api.user_api.id
#   parent_id   = aws_api_gateway_resource.user_update_resource.id
#   path_part   = "{userid}"
# }

# resource "aws_api_gateway_resource" "user_delete_resource" {
#   rest_api_id = aws_api_gateway_rest_api.user_api.id
#   parent_id   = aws_api_gateway_resource.user_resource.id
#   path_part   = "delete"
# }

# resource "aws_api_gateway_resource" "user_delete_userid_resource" {
#   rest_api_id = aws_api_gateway_rest_api.user_api.id
#   parent_id   = aws_api_gateway_resource.user_delete_resource.id
#   path_part   = "{userid}"
# }

# # /user GET, OPTIONS
# resource "aws_api_gateway_method" "user_method" {
#   count         = length(var.methods_user)
#   rest_api_id   = aws_api_gateway_rest_api.user_api.id
#   resource_id   = aws_api_gateway_resource.user_resource.id
#   http_method   = var.methods_user[count.index]
#   authorization = "NONE"
# }

# resource "aws_api_gateway_integration" "user_integration" {
#   count                   = length(var.methods_user)
#   rest_api_id             = aws_api_gateway_rest_api.user_api.id
#   resource_id             = aws_api_gateway_resource.user_resource.id
#   http_method             = aws_api_gateway_method.user_method[count.index].http_method
#   integration_http_method = "POST"
#   type                    = "AWS_PROXY"
#   uri                     = aws_lambda_function.get_user_lambda.invoke_arn
# }

# resource "aws_lambda_permission" "user_permission" {
#   count         = length(var.methods_user)
#   statement_id  = "AllowAPIGatewayInvokeUser${var.methods_user[count.index]}"
#   action        = "lambda:InvokeFunction"
#   function_name = aws_lambda_function.get_user_lambda.function_name
#   principal     = "apigateway.amazonaws.com"
#   source_arn    = "${aws_api_gateway_rest_api.user_api.execution_arn}/*/${var.methods_user[count.index]}/user"
# }

# # /user/{userid} GET, OPTIONS
# resource "aws_api_gateway_method" "user_userid_method" {
#   count         = length(var.methods_user_userid)
#   rest_api_id   = aws_api_gateway_rest_api.user_api.id
#   resource_id   = aws_api_gateway_resource.user_userid_resource.id
#   http_method   = var.methods_user_userid[count.index]
#   authorization = "NONE"
# }

# resource "aws_api_gateway_integration" "user_userid_integration" {
#   count                   = length(var.methods_user_userid)
#   rest_api_id             = aws_api_gateway_rest_api.user_api.id
#   resource_id             = aws_api_gateway_resource.user_userid_resource.id
#   http_method             = aws_api_gateway_method.user_userid_method[count.index].http_method
#   integration_http_method = "POST"
#   type                    = "AWS_PROXY"
#   uri                     = aws_lambda_function.get_user_lambda.invoke_arn
# }

# resource "aws_lambda_permission" "user_userid_permission" {
#   count         = length(var.methods_user_userid)
#   statement_id  = "AllowAPIGatewayInvokeUserUserId${var.methods_user_userid[count.index]}"
#   action        = "lambda:InvokeFunction"
#   function_name = aws_lambda_function.get_user_lambda.function_name
#   principal     = "apigateway.amazonaws.com"
#   source_arn    = "${aws_api_gateway_rest_api.user_api.execution_arn}/*/${var.methods_user_userid[count.index]}/user/*"
# }

# # /user/update/{userid} PATCH, OPTIONS
# resource "aws_api_gateway_method" "user_update_userid_method" {
#   count         = length(var.methods_user_update_userid)
#   rest_api_id   = aws_api_gateway_rest_api.user_api.id
#   resource_id   = aws_api_gateway_resource.user_update_userid_resource.id
#   http_method   = var.methods_user_update_userid[count.index]
#   authorization = "NONE"
# }

# resource "aws_api_gateway_integration" "user_update_userid_integration" {
#   count                   = length(var.methods_user_update_userid)
#   rest_api_id             = aws_api_gateway_rest_api.user_api.id
#   resource_id             = aws_api_gateway_resource.user_update_userid_resource.id
#   http_method             = aws_api_gateway_method.user_update_userid_method[count.index].http_method
#   integration_http_method = "POST"
#   type                    = "AWS_PROXY"
#   uri                     = aws_lambda_function.get_user_lambda.invoke_arn
# }

# resource "aws_lambda_permission" "user_update_userid_permission" {
#   count         = length(var.methods_user_update_userid)
#   statement_id  = "AllowAPIGatewayInvokeUserUpdateUserId${var.methods_user_update_userid[count.index]}"
#   action        = "lambda:InvokeFunction"
#   function_name = aws_lambda_function.get_user_lambda.function_name
#   principal     = "apigateway.amazonaws.com"
#   source_arn    = "${aws_api_gateway_rest_api.user_api.execution_arn}/*/${var.methods_user_update_userid[count.index]}/user/update/*"
# }

# # /user/delete/{userid} DELETE, OPTIONS
# resource "aws_api_gateway_method" "user_delete_userid_method" {
#   count         = length(var.methods_user_delete_userid)
#   rest_api_id   = aws_api_gateway_rest_api.user_api.id
#   resource_id   = aws_api_gateway_resource.user_delete_userid_resource.id
#   http_method   = var.methods_user_delete_userid[count.index]
#   authorization = "NONE"
# }

# resource "aws_api_gateway_integration" "user_delete_userid_integration" {
#   count                   = length(var.methods_user_delete_userid)
#   rest_api_id             = aws_api_gateway_rest_api.user_api.id
#   resource_id             = aws_api_gateway_resource.user_delete_userid_resource.id
#   http_method             = aws_api_gateway_method.user_delete_userid_method[count.index].http_method
#   integration_http_method = "POST"
#   type                    = "AWS_PROXY"
#   uri                     = aws_lambda_function.get_user_lambda.invoke_arn
# }

# resource "aws_lambda_permission" "user_delete_userid_permission" {
#   count         = length(var.methods_user_delete_userid)
#   statement_id  = "AllowAPIGatewayInvokeUserDeleteUserId${var.methods_user_delete_userid[count.index]}"
#   action        = "lambda:InvokeFunction"
#   function_name = aws_lambda_function.get_user_lambda.function_name
#   principal     = "apigateway.amazonaws.com"
#   source_arn    = "${aws_api_gateway_rest_api.user_api.execution_arn}/*/${var.methods_user_delete_userid[count.index]}/user/delete/*"
# }


# Lambda function from S3
resource "aws_lambda_function" "get_user_lambda" {
  function_name = "${var.env}_get_user_lambda"
  handler       = "main.lambda_handler"
  runtime       = "python3.12"

  # Pull from S3 instead of local ZIP
  s3_bucket = var.lambda_artifact_bucket
  s3_key    = "${var.env}/get_user.zip"

  role = aws_iam_role.lambda_exec_role.arn
}

# API Gateway Resources
resource "aws_api_gateway_resource" "user_resource" {
  rest_api_id = aws_api_gateway_rest_api.user_api.id
  parent_id   = aws_api_gateway_rest_api.user_api.root_resource_id
  path_part   = "user"
}

resource "aws_api_gateway_resource" "user_userid_resource" {
  rest_api_id = aws_api_gateway_rest_api.user_api.id
  parent_id   = aws_api_gateway_resource.user_resource.id
  path_part   = "{userid}"
}

resource "aws_api_gateway_resource" "user_update_resource" {
  rest_api_id = aws_api_gateway_rest_api.user_api.id
  parent_id   = aws_api_gateway_resource.user_resource.id
  path_part   = "update"
}

resource "aws_api_gateway_resource" "user_update_userid_resource" {
  rest_api_id = aws_api_gateway_rest_api.user_api.id
  parent_id   = aws_api_gateway_resource.user_update_resource.id
  path_part   = "{userid}"
}

resource "aws_api_gateway_resource" "user_delete_resource" {
  rest_api_id = aws_api_gateway_rest_api.user_api.id
  parent_id   = aws_api_gateway_resource.user_resource.id
  path_part   = "delete"
}

resource "aws_api_gateway_resource" "user_delete_userid_resource" {
  rest_api_id = aws_api_gateway_rest_api.user_api.id
  parent_id   = aws_api_gateway_resource.user_delete_resource.id
  path_part   = "{userid}"
}

# /user methods
resource "aws_api_gateway_method" "user_method" {
  count         = length(var.methods_user)
  rest_api_id   = aws_api_gateway_rest_api.user_api.id
  resource_id   = aws_api_gateway_resource.user_resource.id
  http_method   = var.methods_user[count.index]
  authorization = "NONE"
}

resource "aws_api_gateway_integration" "user_integration" {
  count                   = length(var.methods_user)
  rest_api_id             = aws_api_gateway_rest_api.user_api.id
  resource_id             = aws_api_gateway_resource.user_resource.id
  http_method             = aws_api_gateway_method.user_method[count.index].http_method
  integration_http_method = "POST"
  type                    = "AWS_PROXY"
  uri                     = aws_lambda_function.get_user_lambda.invoke_arn
}

resource "aws_lambda_permission" "user_permission" {
  count         = length(var.methods_user)
  statement_id  = "AllowAPIGatewayInvokeUser${var.methods_user[count.index]}"
  action        = "lambda:InvokeFunction"
  function_name = aws_lambda_function.get_user_lambda.function_name
  principal     = "apigateway.amazonaws.com"
  source_arn    = "${aws_api_gateway_rest_api.user_api.execution_arn}/*/${var.methods_user[count.index]}/user"
}

# /user/{userid} methods
resource "aws_api_gateway_method" "user_userid_method" {
  count         = length(var.methods_user_userid)
  rest_api_id   = aws_api_gateway_rest_api.user_api.id
  resource_id   = aws_api_gateway_resource.user_userid_resource.id
  http_method   = var.methods_user_userid[count.index]
  authorization = "NONE"
}

resource "aws_api_gateway_integration" "user_userid_integration" {
  count                   = length(var.methods_user_userid)
  rest_api_id             = aws_api_gateway_rest_api.user_api.id
  resource_id             = aws_api_gateway_resource.user_userid_resource.id
  http_method             = aws_api_gateway_method.user_userid_method[count.index].http_method
  integration_http_method = "POST"
  type                    = "AWS_PROXY"
  uri                     = aws_lambda_function.get_user_lambda.invoke_arn
}

resource "aws_lambda_permission" "user_userid_permission" {
  count         = length(var.methods_user_userid)
  statement_id  = "AllowAPIGatewayInvokeUserUserId${var.methods_user_userid[count.index]}"
  action        = "lambda:InvokeFunction"
  function_name = aws_lambda_function.get_user_lambda.function_name
  principal     = "apigateway.amazonaws.com"
  source_arn    = "${aws_api_gateway_rest_api.user_api.execution_arn}/*/${var.methods_user_userid[count.index]}/user/*"
}

# /user/update/{userid} methods
resource "aws_api_gateway_method" "user_update_userid_method" {
  count         = length(var.methods_user_update_userid)
  rest_api_id   = aws_api_gateway_rest_api.user_api.id
  resource_id   = aws_api_gateway_resource.user_update_userid_resource.id
  http_method   = var.methods_user_update_userid[count.index]
  authorization = "NONE"
}

resource "aws_api_gateway_integration" "user_update_userid_integration" {
  count                   = length(var.methods_user_update_userid)
  rest_api_id             = aws_api_gateway_rest_api.user_api.id
  resource_id             = aws_api_gateway_resource.user_update_userid_resource.id
  http_method             = aws_api_gateway_method.user_update_userid_method[count.index].http_method
  integration_http_method = "POST"
  type                    = "AWS_PROXY"
  uri                     = aws_lambda_function.get_user_lambda.invoke_arn
}

resource "aws_lambda_permission" "user_update_userid_permission" {
  count         = length(var.methods_user_update_userid)
  statement_id  = "AllowAPIGatewayInvokeUserUpdateUserId${var.methods_user_update_userid[count.index]}"
  action        = "lambda:InvokeFunction"
  function_name = aws_lambda_function.get_user_lambda.function_name
  principal     = "apigateway.amazonaws.com"
  source_arn    = "${aws_api_gateway_rest_api.user_api.execution_arn}/*/${var.methods_user_update_userid[count.index]}/user/update/*"
}

# /user/delete/{userid} methods
resource "aws_api_gateway_method" "user_delete_userid_method" {
  count         = length(var.methods_user_delete_userid)
  rest_api_id   = aws_api_gateway_rest_api.user_api.id
  resource_id   = aws_api_gateway_resource.user_delete_userid_resource.id
  http_method   = var.methods_user_delete_userid[count.index]
  authorization = "NONE"
}

resource "aws_api_gateway_integration" "user_delete_userid_integration" {
  count                   = length(var.methods_user_delete_userid)
  rest_api_id             = aws_api_gateway_rest_api.user_api.id
  resource_id             = aws_api_gateway_resource.user_delete_userid_resource.id
  http_method             = aws_api_gateway_method.user_delete_userid_method[count.index].http_method
  integration_http_method = "POST"
  type                    = "AWS_PROXY"
  uri                     = aws_lambda_function.get_user_lambda.invoke_arn
}

resource "aws_lambda_permission" "user_delete_userid_permission" {
  count         = length(var.methods_user_delete_userid)
  statement_id  = "AllowAPIGatewayInvokeUserDeleteUserId${var.methods_user_delete_userid[count.index]}"
  action        = "lambda:InvokeFunction"
  function_name = aws_lambda_function.get_user_lambda.function_name
  principal     = "apigateway.amazonaws.com"
  source_arn    = "${aws_api_gateway_rest_api.user_api.execution_arn}/*/${var.methods_user_delete_userid[count.index]}/user/delete/*"
}
