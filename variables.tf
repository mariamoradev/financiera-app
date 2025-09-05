variable "region" {
  description = "AWS region"
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "Nombre base del proyecto (prefijo de recursos)"
  type        = string
  default     = "financiera_app"
}

variable "env" {
  description = "Ambiente (dev/stage/prod)"
  type        = string
  default     = "dev"
}

variable "owner" {
  description = "Responsable o equipo"
  type        = string
  default     = "devTeam"
}

# Rutas a los ZIP placeholders infra/lambdas)
variable "lambda_zip_register" {
  description = "Ruta ZIP lambda register"
  type        = string
  default     = "lambdas/register.zip"
}

variable "lambda_zip_login" {
  description = "Ruta ZIP lambda login"
  type        = string
  default     = "lambdas/login.zip"
}

variable "lambda_zip_notify" {
  description = "Ruta ZIP lambda notify/generic"
  type        = string
  default     = "lambdas/notify.zip"
}
