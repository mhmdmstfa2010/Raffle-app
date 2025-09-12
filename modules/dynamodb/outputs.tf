output "table_name" {
  value = aws_dynamodb_table.raffle.name
}

output "table_arn" {
  value = aws_dynamodb_table.raffle.arn
}
