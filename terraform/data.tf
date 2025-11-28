data "aws_dynamodb_table" "shared_table" {
  name = var.shared_table_name
}