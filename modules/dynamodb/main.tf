
resource "aws_dynamodb_table" "raffle" {
  name = var.table_name
  billing_mode = var.billing_mode
  hash_key = var.hash_key   
  table_class = var.table_class
  
  attribute {
    name = var.hash_key
    type = "S"
  }

  tags = {
    Name = var.table_name
    Environment = "production"
  }
}