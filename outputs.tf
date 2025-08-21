output "api_url" {
  description = "Invoke URL for API Gateway"
  value       = "https://${aws_api_gateway_rest_api.user_api.id}.execute-api.${var.region}.amazonaws.com/${var.env}"
}

output "custom_api_url" {
  description = "Custom domain URL for API Gateway"
  value       = "https://api.${var.env}-mch.bicsglobal.com"
}

##############

output "alb_dns_name" {
  value = aws_lb.alb.dns_name
}

output "ecr_repository_url" {
  value = aws_ecr_repository.app.repository_url
}

output "ecs_cluster_name" {
  value = aws_ecs_cluster.ecs.name
}
