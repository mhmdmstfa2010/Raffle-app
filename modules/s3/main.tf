# Bucket for mTLS truststore (RootCA.pem)
resource "aws_s3_bucket" "raffle_bucket" {
  bucket = var.raffle_bucket_name

  tags = {
    Name = var.raffle_bucket_name
  }
}

# Enable versioning for the RootCA bucket
resource "aws_s3_bucket_versioning" "raffle_bucket_versioning" {
  bucket = aws_s3_bucket.raffle_bucket.id
  versioning_configuration {
    status = "Enabled"
  }
}

# Block public access for RootCA bucket
resource "aws_s3_bucket_public_access_block" "raffle_bucket_pab" {
  bucket = aws_s3_bucket.raffle_bucket.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

resource "aws_s3_object" "raffle_rootca" {
  bucket = aws_s3_bucket.raffle_bucket.id
  key    = "RootCA.pem"
  source = var.raffle_bucket_path
  etag   = filemd5(var.raffle_bucket_path)
}

# Website bucket (for static hosting)
resource "aws_s3_bucket" "website" {
  bucket = var.website_bucket_name

  tags = {
    Name = var.website_bucket_name
  }
}

# Website configuration
resource "aws_s3_bucket_website_configuration" "website" {
  bucket = aws_s3_bucket.website.id

  index_document {
    suffix = "apply.html"
  }
  
  error_document {
    key = "apply.html"
  }
}

# Block public access for website bucket (will be overridden by CloudFront OAI policy)
resource "aws_s3_bucket_public_access_block" "website_bucket_pab" {
  bucket = aws_s3_bucket.website.id

  block_public_acls       = true
  block_public_policy     = false  # Allow CloudFront OAI policy
  ignore_public_acls      = true
  restrict_public_buckets = false  # Allow CloudFront OAI access
}

# Upload HTML files
resource "aws_s3_object" "apply_html" {
  bucket = aws_s3_bucket.website.id
  key    = "apply.html"
  source = var.website_apply_path
  etag   = filemd5(var.website_apply_path)
  content_type = "text/html"
}

resource "aws_s3_object" "draw_html" {
  bucket = aws_s3_bucket.website.id
  key    = "draw.html"
  source = var.website_draw_path
  etag   = filemd5(var.website_draw_path)

  content_type = "text/html"
}
