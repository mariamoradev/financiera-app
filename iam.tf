
# IAM Roles y Policies para Lambda (mínimo privilegio)


# Trust policy para Lambda
data "aws_iam_policy_document" "lambda_assume" {
  statement {
    effect = "Allow"
    principals {
      type        = "Service"
      identifiers = ["lambda.amazonaws.com"]
    }
    actions = ["sts:AssumeRole"]
  }
}

# Role principal de Lambda
resource "aws_iam_role" "lambda_execution" {
  name               = "${var.project_name}-${var.env}-lambda-execution-role"
  assume_role_policy = data.aws_iam_policy_document.lambda_assume.json
}

# Permisos mínimos para escribir logs en CloudWatch
resource "aws_iam_role_policy_attachment" "lambda_logs" {
  role       = aws_iam_role.lambda_execution.name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"
}

# Política fina para acceder S3/SQS/Dynamo/Secrets (solo recursos de este proyecto)
data "aws_iam_policy_document" "lambda_access" {
  statement {
    sid     = "DynamoAccess"
    effect  = "Allow"
    actions = ["dynamodb:PutItem", "dynamodb:GetItem", "dynamodb:UpdateItem", "dynamodb:Query", "dynamodb:Scan"]
    resources = [
      aws_dynamodb_table.user.arn,
      aws_dynamodb_table.card.arn,
      aws_dynamodb_table.transaction.arn,
      aws_dynamodb_table.card_error.arn,
      aws_dynamodb_table.notification.arn,
      aws_dynamodb_table.notification_error.arn
    ]
  }

  statement {
    sid     = "S3Access"
    effect  = "Allow"
    actions = ["s3:PutObject", "s3:GetObject", "s3:ListBucket"]
    resources = [
      aws_s3_bucket.avatars.arn,
      "${aws_s3_bucket.avatars.arn}/*",
      aws_s3_bucket.email_templates.arn,
      "${aws_s3_bucket.email_templates.arn}/*",
      aws_s3_bucket.transaction_reports.arn,
      "${aws_s3_bucket.transaction_reports.arn}/*"
    ]
  }

  statement {
    sid     = "SQSAccess"
    effect  = "Allow"
    actions = ["sqs:SendMessage", "sqs:ReceiveMessage", "sqs:DeleteMessage", "sqs:GetQueueAttributes", "sqs:ChangeMessageVisibility"]
    resources = [
      aws_sqs_queue.create_request_card.arn,
      aws_sqs_queue.create_request_card_dlq.arn,
      aws_sqs_queue.notification_email.arn,
      aws_sqs_queue.notification_email_dlq.arn
    ]
  }

  statement {
    sid       = "SecretsRead"
    effect    = "Allow"
    actions   = ["secretsmanager:GetSecretValue"]
    resources = [aws_secretsmanager_secret.password_secret.arn]
  }
}

resource "aws_iam_policy" "lambda_access" {
  name   = "${var.project_name}-${var.env}-lambda-access"
  policy = data.aws_iam_policy_document.lambda_access.json
}

resource "aws_iam_role_policy_attachment" "lambda_access_attach" {
  role       = aws_iam_role.lambda_execution.name
  policy_arn = aws_iam_policy.lambda_access.arn
}
