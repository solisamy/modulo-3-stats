# 1. Comprimir el código automáticamente
data "archive_file" "lambda_zip" {
  type        = "zip"
  source_dir  = "${path.module}/../src"
  output_path = "${path.module}/lambda_function.zip"
}

# 2. La Función Lambda
resource "aws_lambda_function" "stats_lambda" {
  filename      = data.archive_file.lambda_zip.output_path
  function_name = "${var.project_name}-function"
  role          = aws_iam_role.lambda_role.arn
  handler       = "index.handler" # Asumiendo que tu archivo es index.js y exportas .handler
  runtime       = "nodejs18.x"    # O la versión que prefieras
  
  source_code_hash = data.archive_file.lambda_zip.output_base64sha256

  # Pasamos el nombre de la tabla como variable de entorno
  environment {
    variables = {
      TABLE_NAME = data.aws_dynamodb_table.shared_table.name
    }
  }
}