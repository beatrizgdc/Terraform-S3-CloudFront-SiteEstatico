variable "project_name" {
  description = "Nome do projeto"
  type        = string
}

variable "environment" {
  description = "Ambiente (ex: staging, prod)"
  type        = string
}

variable "bucket_name" {
  description = "Nome do bucket S3"
  type        = string
}

variable "domain_name" {
  description = "Domínio principal (ex: site.com.br)"
  type        = string
}

variable "alternative_domains" {
  description = "Domínios alternativos (ex: www.site.com.br)"
  type        = list(string)
  default     = []
}

variable "acm_certificate_arn" {
  description = "ARN do certificado ACM (US-EAST-1)"
  type        = string
}
