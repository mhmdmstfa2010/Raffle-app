module "iam" {
  source           = "./modules/iam"
  role_name        = var.role_name
  role_description = var.role_description
}

module "dynamodb" {
  source       = "./modules/dynamodb"
  table_name   = var.table_name
  table_class  = var.table_class
  billing_mode = var.billing_mode
  hash_key     = var.hash_key
}

module "lambda" {
  source        = "./modules/lambda"
  role          = module.iam.lambda_role_arn
  architectures = var.architectures
  runtime       = var.runtime
  table_name    = var.table_name
}

module "acm" {
  source      = "./modules/acm"
  domain_name = var.domain_name
}

module "api" {
  source          = "./modules/api"
  api_name        = var.api_name
  domain_name     = var.domain_name
  certificate_arn = module.acm.acm_certificate_arn
  zone_id         = module.acm.zone_id

  apply_lambda_arn = module.lambda.apply-raffle_arn
  draw_lambda_arn  = module.lambda.draw-raffle_arn
  count_lambda_arn = module.lambda.count-raffle_arn

  raffle_bucket_path = var.raffle_bucket_path
  raffle_bucket_name = var.raffle_bucket_name
  raffle_bucket_version = module.s3.raffle_bucket_version
}

module "route53" {
  source             = "./modules/route53"
  zone_id            = module.acm.zone_id
  domain_name        = var.domain_name
  api_domain_target  = module.api.api_domain_target
  api_domain_zone_id = module.api.api_domain_zone_id
  alias_name         = var.alias_name
}

module "s3" {
  source             = "./modules/s3"
  raffle_bucket_path = var.raffle_bucket_path
  raffle_bucket_name = var.raffle_bucket_name
  website_apply_path = var.website_apply_path
  website_draw_path = var.website_draw_path  
  website_bucket_name = var.website_bucket_name
}

module "cloudfront" {
  source             = "./modules/cloudfront"
  website_bucket_name = var.website_bucket_name
  website_bucket_endpoint = module.s3.website_bucket_endpoint
  website_bucket_regional_domain_name = module.s3.website_bucket_regional_domain_name
  domain_name = var.domain_name
  acm_certificate_arn = module.acm.acm_certificate_arn
  zone_id = module.acm.zone_id
}