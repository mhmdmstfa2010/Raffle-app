resource "aws_apigatewayv2_api" "raffle_api" {
  name          = var.api_name
  protocol_type = "HTTP"
  disable_execute_api_endpoint = true
  
  cors_configuration {
    allow_credentials = false
    allow_headers     = ["*"]
    allow_methods     = ["*"]
    allow_origins     = ["*"]
    expose_headers    = ["*"]
    max_age           = 300
  }
}

# Integrations
resource "aws_apigatewayv2_integration" "apply" {
  api_id                 = aws_apigatewayv2_api.raffle_api.id
  integration_type       = "AWS_PROXY"
  integration_uri        = var.apply_lambda_arn
  integration_method     = "POST"
  payload_format_version = "2.0"
}

resource "aws_apigatewayv2_integration" "draw" {
  api_id                 = aws_apigatewayv2_api.raffle_api.id
  integration_type       = "AWS_PROXY"
  integration_uri        = var.draw_lambda_arn
  integration_method     = "POST"
  payload_format_version = "2.0"
}

resource "aws_apigatewayv2_integration" "count" {
  api_id                 = aws_apigatewayv2_api.raffle_api.id
  integration_type       = "AWS_PROXY"
  integration_uri        = var.count_lambda_arn
  integration_method     = "POST"
  payload_format_version = "2.0"
}

# Routes
resource "aws_apigatewayv2_route" "apply" {
  api_id    = aws_apigatewayv2_api.raffle_api.id
  route_key = "POST /raffle/apply"
  target    = "integrations/${aws_apigatewayv2_integration.apply.id}"
}

resource "aws_apigatewayv2_route" "draw" {
  api_id    = aws_apigatewayv2_api.raffle_api.id
  route_key = "GET /raffle/draw"
  target    = "integrations/${aws_apigatewayv2_integration.draw.id}"
}

resource "aws_apigatewayv2_route" "count" {
  api_id    = aws_apigatewayv2_api.raffle_api.id
  route_key = "GET /raffle/count"
  target    = "integrations/${aws_apigatewayv2_integration.count.id}"
}

# Stage
resource "aws_apigatewayv2_stage" "dev" {
  api_id      = aws_apigatewayv2_api.raffle_api.id
  name        = "dev"
  auto_deploy = true
}

# Custom Domain
resource "aws_apigatewayv2_domain_name" "raffle_api" {
  domain_name = "api.${var.domain_name}"

  domain_name_configuration {
    certificate_arn = var.certificate_arn
    endpoint_type   = "REGIONAL"
    security_policy = "TLS_1_2"
  }
  # mutual_tls_authentication {
  #   truststore_uri     = "s3://${var.raffle_bucket_name}/RootCA.pem"
  #   truststore_version = var.raffle_bucket_version
  # }
}

# API Mapping
resource "aws_apigatewayv2_api_mapping" "raffle_api" {
  api_id          = aws_apigatewayv2_api.raffle_api.id
  domain_name     = aws_apigatewayv2_domain_name.raffle_api.id
  stage           = aws_apigatewayv2_stage.dev.id

  # api_mapping_key = "raffle"  # Remove this to make paths cleaner
}

# Lambda Permissions
resource "aws_lambda_permission" "apply_invoke" {
  statement_id  = "AllowAPIGatewayInvokeApply"
  action        = "lambda:InvokeFunction"
  function_name = var.apply_lambda_arn
  principal     = "apigateway.amazonaws.com"
  source_arn    = "${aws_apigatewayv2_api.raffle_api.execution_arn}/*/*"
}

resource "aws_lambda_permission" "draw_invoke" {
  statement_id  = "AllowAPIGatewayInvokeDraw"
  action        = "lambda:InvokeFunction"
  function_name = var.draw_lambda_arn
  principal     = "apigateway.amazonaws.com"
  source_arn    = "${aws_apigatewayv2_api.raffle_api.execution_arn}/*/*"
}

resource "aws_lambda_permission" "count_invoke" {
  statement_id  = "AllowAPIGatewayInvokeCount"
  action        = "lambda:InvokeFunction"
  function_name = var.count_lambda_arn
  principal     = "apigateway.amazonaws.com"
  source_arn    = "${aws_apigatewayv2_api.raffle_api.execution_arn}/*/*"
}
