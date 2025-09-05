
# Secrets Manager


# Para guardar, por ejemplo, pepper de password u otros
resource "aws_secretsmanager_secret" "password_secret" {
  name        = "${var.project_name}-${var.env}-password-secret"
  description = "Secret for password hashing pepper or other auth secrets"
}
