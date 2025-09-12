output "api_endpoint" {
  value = aws_apigatewayv2_api.raffle_api.api_endpoint
}

output "custom_domain" {
  value = aws_apigatewayv2_domain_name.raffle_api.domain_name
}

output "api_domain_zone_id" {
  value = aws_apigatewayv2_domain_name.raffle_api.domain_name_configuration[0].hosted_zone_id
}

output "api_domain_target" {
  value = aws_apigatewayv2_domain_name.raffle_api.domain_name_configuration[0].target_domain_name
}
