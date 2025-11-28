output "api_endpoint" {
  description = "Tu URL base para las estadisticas"
  value       = aws_apigatewayv2_api.http_api.api_endpoint
}

output "test_url" {
  description = "Ejemplo de uso"
  value       = "${aws_apigatewayv2_api.http_api.api_endpoint}/stats/PROBAR_CODIGO_AQUI"
}