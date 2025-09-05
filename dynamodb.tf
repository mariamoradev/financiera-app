
# Tablas DynamoDB


# USERS: pk=uuid, sk=document
resource "aws_dynamodb_table" "user" {
  name         = "${var.project_name}-user-table"
  billing_mode = "PAY_PER_REQUEST"

  hash_key  = "uuid"
  range_key = "document"

  attribute {
    name = "uuid"
    type = "S"
  }

  attribute {
    name = "document"
    type = "S"
  }
}

# CARDS: pk=uuid, sk=createdAt
resource "aws_dynamodb_table" "card" {
  name         = "${var.project_name}-card-table"
  billing_mode = "PAY_PER_REQUEST"

  hash_key  = "uuid"
  range_key = "createdAt"

  attribute {
    name = "uuid"
    type = "S"
  }

  attribute {
    name = "createdAt"
    type = "S"
  }
}

# TRANSACTIONS: pk=uuid, sk=createdAt
resource "aws_dynamodb_table" "transaction" {
  name         = "${var.project_name}-transaction-table"
  billing_mode = "PAY_PER_REQUEST"

  hash_key  = "uuid"
  range_key = "createdAt"

  attribute {
    name = "uuid"
    type = "S"
  }

  attribute {
    name = "createdAt"
    type = "S"
  }
}

# CARD ERRORS: pk=uuid, sk=createdAt
resource "aws_dynamodb_table" "card_error" {
  name         = "${var.project_name}-card-table-error"
  billing_mode = "PAY_PER_REQUEST"

  hash_key  = "uuid"
  range_key = "createdAt"

  attribute {
    name = "uuid"
    type = "S"
  }

  attribute {
    name = "createdAt"
    type = "S"
  }
}

# NOTIFICATIONS: pk=uuid, sk=createdAt
resource "aws_dynamodb_table" "notification" {
  name         = "${var.project_name}-notification-table"
  billing_mode = "PAY_PER_REQUEST"

  hash_key  = "uuid"
  range_key = "createdAt"

  attribute {
    name = "uuid"
    type = "S"
  }

  attribute {
    name = "createdAt"
    type = "S"
  }
}

# NOTIFICATION ERRORS: pk=uuid, sk=createdAt
resource "aws_dynamodb_table" "notification_error" {
  name         = "${var.project_name}-notification-error-table"
  billing_mode = "PAY_PER_REQUEST"

  hash_key  = "uuid"
  range_key = "createdAt"

  attribute {
    name = "uuid"
    type = "S"
  }

  attribute {
    name = "createdAt"
    type = "S"
  }
}
