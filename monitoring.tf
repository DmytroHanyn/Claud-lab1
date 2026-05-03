# SNS topic
resource "aws_sns_topic" "lambda_alarms" {
  name = "cloudtech-lab4-lambda-alarms"
}

# Email підписка
resource "aws_sns_topic_subscription" "email_target" {
  topic_arn = aws_sns_topic.lambda_alarms.arn
  protocol  = "email"
  endpoint  = var.alert_email
}

# Список lambda функцій
locals {
  lambda_functions = [
    "get-all-authors",
    "get-all-courses",
    "get-course",
    "save-course",
    "update-course",
    "delete-course"
  ]
}

# Alarm для помилок
resource "aws_cloudwatch_metric_alarm" "lambda_errors" {
  for_each = toset(local.lambda_functions)

  alarm_name          = "${each.key}-error-alarm"
  comparison_operator = "GreaterThanOrEqualToThreshold"
  evaluation_periods  = 1
  metric_name         = "Errors"
  namespace           = "AWS/Lambda"
  period              = 60
  statistic           = "Sum"
  threshold           = 1

  alarm_description = "Lambda ${each.key} має помилку!"

  dimensions = {
    FunctionName = each.key
  }

  alarm_actions = [aws_sns_topic.lambda_alarms.arn]
}
