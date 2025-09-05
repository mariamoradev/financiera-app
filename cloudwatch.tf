# Alarms básicas (errores de Lambda)

resource "aws_cloudwatch_metric_alarm" "lambda_register_errors" {
  alarm_name          = "${var.project_name}-${var.env}-register-errors"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = 1
  metric_name         = "Errors"
  namespace           = "AWS/Lambda"
  period              = 60
  statistic           = "Sum"
  threshold           = 0
  dimensions = {
    FunctionName = aws_lambda_function.register_lambda.function_name
  }
}

resource "aws_cloudwatch_metric_alarm" "lambda_login_errors" {
  alarm_name          = "${var.project_name}-${var.env}-login-errors"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = 1
  metric_name         = "Errors"
  namespace           = "AWS/Lambda"
  period              = 60
  statistic           = "Sum"
  threshold           = 0
  dimensions = {
    FunctionName = aws_lambda_function.login_lambda.function_name
  }
}
