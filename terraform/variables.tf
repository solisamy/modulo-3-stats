variable "aws_region" {
  description = "Región de AWS"
  default     = "us-west-1" # O la región que estén usando
}

variable "shared_table_name" {
  description = "El nombre EXACTO de la tabla DynamoDB creada por el Modulo 1"
  default     = "sortener-urls" # <--- VERIFICA ESTO EN TU CONSOLA AWS
}

variable "project_name" {
  default = "url-shortener-stats"
}