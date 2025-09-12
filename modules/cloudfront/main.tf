resource "aws_cloudfront_distribution" "raffle_distribution" {
  origin {
    domain_name = var.website_bucket_regional_domain_name
    origin_id   = "s3-raffle-origin"

    s3_origin_config {
      origin_access_identity = aws_cloudfront_origin_access_identity.raffle_oai.cloudfront_access_identity_path
    }
  }

  enabled             = true
  is_ipv6_enabled     = true
  comment             = "Raffle CloudFront Distribution"
  default_root_object = "apply.html"

  aliases = [var.domain_name] # "jepreel710.link"

  default_cache_behavior {
    allowed_methods  = ["GET", "HEAD"]
    cached_methods   = ["GET", "HEAD"]
    target_origin_id = "s3-raffle-origin"

    viewer_protocol_policy = "redirect-to-https"

    forwarded_values {
      query_string = false
      cookies {
        forward = "none"
      }
    }
  }

  price_class = "PriceClass_100"

  restrictions {
    geo_restriction {
      restriction_type = "none"
    }
  }

  viewer_certificate {
    acm_certificate_arn      = var.acm_certificate_arn
    ssl_support_method       = "sni-only"
    minimum_protocol_version = "TLSv1.2_2021"
  }

  tags = {
    Name = "raffle-distribution"
  }
}


# CloudFront Origin Access Identity (OAI) to access private S3 bucket
resource "aws_cloudfront_origin_access_identity" "raffle_oai" {
  comment = "OAI for raffle website"
}

# S3 Bucket Policy to allow CloudFront OAI to read objects
resource "aws_s3_bucket_policy" "raffle_bucket_policy" {
  bucket = var.website_bucket_name

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid       = "AllowCloudFrontRead"
        Effect    = "Allow"
        Principal = {
          AWS = aws_cloudfront_origin_access_identity.raffle_oai.iam_arn
        }
        Action    = "s3:GetObject"
        Resource  = "arn:aws:s3:::${var.website_bucket_name}/*"
      }
    ]
  })
}

# Route53 Alias record to CloudFront
resource "aws_route53_record" "raffle_alias" {
  zone_id = var.zone_id
  name    = var.domain_name   # "jepreel710.link"
  type    = "A"

  alias {
    name                   = aws_cloudfront_distribution.raffle_distribution.domain_name
    zone_id                = aws_cloudfront_distribution.raffle_distribution.hosted_zone_id
    evaluate_target_health = false
  }
}
