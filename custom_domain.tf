resource "aws_api_gateway_domain_name" "custom_domain" {
  domain_name              = "api.${var.env}-mch.bicsglobal.com"
  regional_certificate_arn = var.acm_certificate_arn

  endpoint_configuration {
    types = ["REGIONAL"]
  }
}

resource "aws_api_gateway_base_path_mapping" "env_mapping" {
  domain_name = aws_api_gateway_domain_name.custom_domain.domain_name
  api_id      = aws_api_gateway_rest_api.user_api.id
  stage_name  = aws_api_gateway_stage.api_stage.stage_name
}
