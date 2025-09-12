data "aws_route53_zone" "raffle_zone" {
  name = var.domain_name
}

resource "aws_acm_certificate" "raffle_certificate" {
  domain_name       = var.domain_name
  subject_alternative_names = ["api.${var.domain_name}"]
  validation_method = "DNS"
  key_algorithm     = "RSA_2048"
  
  tags = {
    Name = "raffle-certificate"
    Environment = "production"
  }
  lifecycle {
    create_before_destroy = true
  }
}

resource "aws_route53_record" "validation" {
  for_each = {
    for dvo in aws_acm_certificate.raffle_certificate.domain_validation_options : dvo.domain_name => {
      name   = dvo.resource_record_name
      record = dvo.resource_record_value
      type   = dvo.resource_record_type
    }
  }
  allow_overwrite = true
  name            = each.value.name
  records         = [each.value.record]
  ttl             = 60
  type            = each.value.type
  zone_id         = data.aws_route53_zone.raffle_zone.zone_id # zone_id is the zone id of the domain name
}

resource "aws_acm_certificate_validation" "raffle_cert_validation" {
  certificate_arn         = aws_acm_certificate.raffle_certificate.arn
  validation_record_fqdns = [for record in aws_route53_record.validation : record.fqdn]
}
