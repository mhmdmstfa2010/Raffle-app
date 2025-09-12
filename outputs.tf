output "apply-raffle_arn" {
  value = module.lambda.apply-raffle_arn
}

output "count-raffle_arn" {
  value = module.lambda.count-raffle_arn
}

output "draw-raffle_arn" {
  value = module.lambda.draw-raffle_arn
}       
output "name" {
  value = module.dynamodb.table_name
}

output "table_arn" {
  value = module.dynamodb.table_arn
}

output "lambda_role_name" {
  value = module.iam.lambda_role_name
}   
output "lambda_role_arn" {
  value = module.iam.lambda_role_arn
}

output "certificate_arn" {
  value = module.acm.acm_certificate_arn
}
output "raffle_bucket_name" {
  value = module.s3.raffle_bucket_name  
}
output "raffle_bucket_version" {
  value = module.s3.raffle_bucket_version
}

