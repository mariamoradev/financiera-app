
# Outputs para devs


# API
output "api_endpoint" {
  description = "HTTP API endpoint base"
  value       = aws_apigatewayv2_api.http_api.api_endpoint
}

# S3
output "bucket_avatars" {
  value = aws_s3_bucket.avatars.bucket
}
output "bucket_email_templates" {
  value = aws_s3_bucket.email_templates.bucket
}
output "bucket_transaction_reports" {
  value = aws_s3_bucket.transaction_reports.bucket
}

# SQS
output "queue_create_request_card_url" {
  value = aws_sqs_queue.create_request_card.id
}
output "queue_notification_email_url" {
  value = aws_sqs_queue.notification_email.id
}

# Dynamo
output "dynamodb_user_table" {
  value = aws_dynamodb_table.user.name
}
output "dynamodb_card_table" {
  value = aws_dynamodb_table.card.name
}
output "dynamodb_transaction_table" {
  value = aws_dynamodb_table.transaction.name
}
output "dynamodb_card_error_table" {
  value = aws_dynamodb_table.card_error.name
}
output "dynamodb_notification_table" {
  value = aws_dynamodb_table.notification.name
}
output "dynamodb_notification_error_table" {
  value = aws_dynamodb_table.notification_error.name
}

# Secrets
output "password_secret_arn" {
  value = aws_secretsmanager_secret.password_secret.arn
}
