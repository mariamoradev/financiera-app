# Buckets S3

# Avatares de usuario (user-service upload)
resource "aws_s3_bucket" "avatars" {
  bucket        = "${replace(var.project_name, "_", "-")}-${var.env}-avatars"
  force_destroy = false
}

# Plantillas HTML para notificaciones (notification-service)
resource "aws_s3_bucket" "email_templates" {
  bucket        = "${replace(var.project_name, "_", "-")}-${var.env}-templates-email-notification"
  force_destroy = false
}

# Reportes de transacciones (card-service)
resource "aws_s3_bucket" "transaction_reports" {
  # nombre global único: env para minimizar choques
  bucket        = "${replace(var.project_name, "_", "-")}-${var.env}-transactions-report-bucket"
  force_destroy = false
}

# Bloqueo público por seguridad (todos privados por defecto)
resource "aws_s3_bucket_public_access_block" "avatars" {
  bucket                  = aws_s3_bucket.avatars.id
  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

resource "aws_s3_bucket_public_access_block" "email_templates" {
  bucket                  = aws_s3_bucket.email_templates.id
  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

resource "aws_s3_bucket_public_access_block" "transaction_reports" {
  bucket                  = aws_s3_bucket.transaction_reports.id
  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}
