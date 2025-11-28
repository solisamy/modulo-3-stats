# 1. El Rol que asume la Lambda
resource "aws_iam_role" "lambda_role" {
  name = "${var.project_name}-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Action = "sts:AssumeRole"
      Effect = "Allow"
      Principal = {
        Service = "lambda.amazonaws.com"
      }
    }]
  })
}

# 2. La política básica para guardar logs en CloudWatch
resource "aws_iam_role_policy_attachment" "lambda_basic_execution" {
  role       = aws_iam_role.lambda_role.name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"
}

# 3. La política personalizada para leer DynamoDB
resource "aws_iam_role_policy" "dynamo_read_policy" {
  name = "dynamodb-read-access"
  role = aws_iam_role.lambda_role.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect   = "Allow"
        Action   = [
          "dynamodb:GetItem",
          "dynamodb:Query" // Por si acaso quieren hacer consultas complejas luego
        ]
        # Aquí la magia: referenciamos el ARN de la tabla desde data.tf
        Resource = data.aws_dynamodb_table.shared_table.arn
      }
    ]
  })
}