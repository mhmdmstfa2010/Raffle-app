

resource "aws_route53_record" "api_gateway" {
  zone_id = var.zone_id               
  name    = "api.${var.domain_name}"  
  type    = "A"

  alias {
    name                   = var.api_domain_target
    zone_id                = var.api_domain_zone_id
    evaluate_target_health = true   
  }
}
