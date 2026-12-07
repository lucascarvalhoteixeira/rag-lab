output "api_url" {
  description = "Endpoint de consulta; já inclui /ask."
  value       = "${aws_apigatewayv2_api.http.api_endpoint}/ask"
}
output "bucket" {
  description = "Bucket dos documentos e do índice."
  value       = data.aws_s3_bucket.docs.id
}
output "ingest_function" {
  description = "Função que lê docs/ e monta o índice."
  value       = aws_lambda_function.ingest.function_name
}
output "log_table" {
  description = "Tabela de registro das consultas."
  value       = aws_dynamodb_table.log.name
}
