# ZIP automático para cada Lambda
data "archive_file" "user" {
  type        = "zip"
  source_file = "${path.module}/lambdas/user/index.js"
  output_path = "${path.module}/lambdas/user.zip"
}

data "archive_file" "register" {
  type        = "zip"
  source_file = "${path.module}/lambdas/register/index.js"
  output_path = "${path.module}/lambdas/register.zip"
}

data "archive_file" "login" {
  type        = "zip"
  source_file = "${path.module}/lambdas/login/index.js"
  output_path = "${path.module}/lambdas/login.zip"
}

# Lambda User
resource "aws_lambda_function" "user_lambda" {
  function_name    = "${var.project_name}-${var.env}-user-lambda"
  role             = aws_iam_role.lambda_execution.arn
  handler          = "index.handler"
  runtime          = "nodejs18.x"
  filename         = data.archive_file.user.output_path
  source_code_hash = data.archive_file.user.output_base64sha256
  timeout          = 10
  memory_size      = 256
}

# Lambda Register
resource "aws_lambda_function" "register_lambda" {
  function_name    = "${var.project_name}-${var.env}-register-lambda"
  role             = aws_iam_role.lambda_execution.arn
  handler          = "index.handler"
  runtime          = "nodejs18.x"
  filename         = data.archive_file.register.output_path
  source_code_hash = data.archive_file.register.output_base64sha256
  timeout          = 10
  memory_size      = 256
}

# Lambda Login
resource "aws_lambda_function" "login_lambda" {
  function_name    = "${var.project_name}-${var.env}-login-lambda"
  role             = aws_iam_role.lambda_execution.arn
  handler          = "index.handler"
  runtime          = "nodejs18.x"
  filename         = data.archive_file.login.output_path
  source_code_hash = data.archive_file.login.output_base64sha256
  timeout          = 10
  memory_size      = 256
}
