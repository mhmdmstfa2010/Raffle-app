output "apply-raffle_arn" {
  value = aws_lambda_function.apply-raffle.arn
}

output "count-raffle_arn" {
  value = aws_lambda_function.count-raffle.arn
}

output "draw-raffle_arn" {
  value = aws_lambda_function.draw-raffle.arn
}   
    