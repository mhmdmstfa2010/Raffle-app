output "acm_certificate_arn" {
  value = aws_acm_certificate.raffle_certificate.arn
}

output "zone_id" {
  value = data.aws_route53_zone.raffle_zone.zone_id
}