output "record_name" {
  value = aws_route53_record.api_gateway.name
}
output "zone_id" {
  value = aws_route53_record.api_gateway.zone_id
}

