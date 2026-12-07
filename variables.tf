variable "region" {
  description = "Região do laboratório AWS Academy."
  type        = string
  default     = "us-east-1"
}
variable "name_prefix" {
  description = "Prefixo dos recursos do AuditRAG."
  type        = string
  default     = "auditrag"
}
variable "gemini_api_key" {
  description = "Chave do Google AI Studio via TF_VAR_gemini_api_key; nunca em arquivo."
  type        = string
  sensitive   = true
}
variable "gemini_model" {
  description = "Modelo de geração; confirmar disponibilidade antes do deploy."
  type        = string
  default     = "gemini-3.5-flash-lite"
}
variable "embed_model" {
  description = "Modelo de embeddings; confirmar disponibilidade antes da ingestão."
  type        = string
  default     = "gemini-embedding-001"
}
variable "top_k" {
  description = "Quantidade de trechos recuperados por consulta."
  type        = number
  default     = 4
}
variable "max_output_tokens" {
  description = "Teto de tokens da geração."
  type        = number
  default     = 512
}
