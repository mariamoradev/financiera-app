
# SQS + DLQ


# Card requests (DEBIT/CREDIT) - consumida por card-service
resource "aws_sqs_queue" "create_request_card_dlq" {
  name = "${var.project_name}-${var.env}-error-create-request-card-sqs"
}

resource "aws_sqs_queue" "create_request_card" {
  name = "${var.project_name}-${var.env}-create-request-card-sqs"

  redrive_policy = jsonencode({
    deadLetterTargetArn = aws_sqs_queue.create_request_card_dlq.arn
    maxReceiveCount     = 5
  })
}

# Notification emails - consumida por notification-service
resource "aws_sqs_queue" "notification_email_dlq" {
  name = "${var.project_name}-${var.env}-notification-email-error-sqs"
}

resource "aws_sqs_queue" "notification_email" {
  name = "${var.project_name}-${var.env}-notification-email-sqs"

  redrive_policy = jsonencode({
    deadLetterTargetArn = aws_sqs_queue.notification_email_dlq.arn
    maxReceiveCount     = 5
  })
}
