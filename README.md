# 📊 Módulo 3: Servicio de Estadísticas (URL Shortener)

Este módulo es un microservicio Serverless encargado de visualizar las métricas de uso de los enlaces acortados. Forma parte de la arquitectura distribuida del parcial de Cloud Computing.

## 🚀 Tecnologías

- **AWS Lambda:** Procesamiento de datos (Node.js 18).
- **AWS DynamoDB:** Base de datos NoSQL (Lectura de historial).
- **Terraform:** Infraestructura como Código (IaC).
- **GitHub Actions:** CI/CD Pipeline.

## ⚙️ Arquitectura

El servicio expone un endpoint HTTP que consulta una tabla DynamoDB compartida (`sortener-urls`), procesa el historial de visitas crudo y devuelve un JSON con estadísticas agregadas por día.

**Endpoint Principal:**
`GET /stats/{codigo}`

## 📋 Prerrequisitos

1.  Tener la tabla `sortener-urls` creada en la región `us-west-1`.
2.  La tabla debe tener una estructura con `visit_history` (List) y `code` (Partition Key).

## 🛠️ Despliegue (Manual)

```bash
cd terraform
terraform init
terraform apply