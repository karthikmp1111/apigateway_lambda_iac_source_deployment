resource "aws_api_gateway_deployment" "user_api_deployment" {
  depends_on = [
    aws_api_gateway_method.generate_otp_method,
    aws_api_gateway_integration.generate_otp_integration,

    aws_api_gateway_method.verify_user_method,
    aws_api_gateway_integration.verify_user_integration,

    aws_api_gateway_method.role_switch_method,
    aws_api_gateway_integration.role_switch_integration,

    aws_api_gateway_method.sso_code_method,
    aws_api_gateway_integration.sso_code_integration,

    aws_api_gateway_method.user_method,
    aws_api_gateway_integration.user_integration,

    aws_api_gateway_method.user_userid_method,
    aws_api_gateway_integration.user_userid_integration,

    aws_api_gateway_method.user_update_userid_method,
    aws_api_gateway_integration.user_update_userid_integration,

    aws_api_gateway_method.user_delete_userid_method,
    aws_api_gateway_integration.user_delete_userid_integration
  ]

  rest_api_id = aws_api_gateway_rest_api.user_api.id
}

resource "aws_api_gateway_stage" "api_stage" {
  deployment_id = aws_api_gateway_deployment.user_api_deployment.id
  rest_api_id   = aws_api_gateway_rest_api.user_api.id
  stage_name    = var.env
}
