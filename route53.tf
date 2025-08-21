data "aws_route53_zone" "selected" {
  name         = "${var.env}-mch.bicsglobal.com."
  private_zone = false
}

resource "aws_route53_record" "api_custom_domain" {
  zone_id = data.aws_route53_zone.selected.zone_id
  name    = "api.${var.env}-mch.bicsglobal.com"
  type    = "A"

  alias {
    name                   = aws_api_gateway_domain_name.custom_domain.regional_domain_name
    zone_id                = aws_api_gateway_domain_name.custom_domain.regional_zone_id
    evaluate_target_health = false
  }
}

resource "aws_route53_record" "alb_app" {
  zone_id = data.aws_route53_zone.selected.zone_id
  name    = "app.${var.env}-mch.bicsglobal.com"
  type    = "A"

  alias {
    name                   = aws_lb.alb.dns_name
    zone_id                = aws_lb.alb.zone_id
    evaluate_target_health = true
  }
}
