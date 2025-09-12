output "raffle_bucket_name" {
  value = aws_s3_bucket.raffle_bucket.bucket    
}   
output "raffle_bucket_version" {
  value = aws_s3_object.raffle_rootca.version_id
}


output "website_bucket_name" {
  value = aws_s3_bucket.website.bucket
}

output "website_bucket_endpoint" {
  value = aws_s3_bucket_website_configuration.website.website_endpoint
}

output "website_bucket_regional_domain_name" {
  value = aws_s3_bucket.website.bucket_regional_domain_name
}
