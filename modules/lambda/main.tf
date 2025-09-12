resource "aws_lambda_function" "apply-raffle" {
  function_name    = "apply-raffle"
  role             = var.role
  handler          = "apply.handler"
  runtime          = var.runtime
  architectures    = var.architectures
  memory_size      = 128
  timeout          = 10
  filename         = "${path.module}/apply.zip"
  source_code_hash = filebase64sha256("${path.module}/apply.zip")

  environment {
    variables = {
      DYNAMODB_TABLE = var.table_name
    }
  }

  package_type = "Zip"
}

resource "aws_lambda_function" "count-raffle" {
  function_name    = "count-raffle"
  role             = var.role
  handler          = "count.handler"
  runtime          = var.runtime
  architectures    = var.architectures
  memory_size      = 128
  timeout          = 10
  filename         = "${path.module}/count.zip"
  source_code_hash = filebase64sha256("${path.module}/count.zip")

  environment {
    variables = {
      DYNAMODB_TABLE = var.table_name
    }
  }
}

resource "aws_lambda_function" "draw-raffle" {
  function_name    = "draw-raffle"
  role             = var.role
  handler          = "draw.handler"
  runtime          = var.runtime
  architectures    = var.architectures
  memory_size      = 128
  timeout          = 10
  filename         = "${path.module}/draw.zip"
  source_code_hash = filebase64sha256("${path.module}/draw.zip")

  environment {
    variables = {
      DYNAMODB_TABLE = var.table_name
    }
  }
}

# CloudWatch Log Groups
resource "aws_cloudwatch_log_group" "apply_logs" {
  name              = "/aws/lambda/apply-raffle"
  retention_in_days = 14
}

resource "aws_cloudwatch_log_group" "count_logs" {
  name              = "/aws/lambda/count-raffle"
  retention_in_days = 14
}

resource "aws_cloudwatch_log_group" "draw_logs" {
  name              = "/aws/lambda/draw-raffle"
  retention_in_days = 14
}
