resource "aws_iam_role" "lambda_role" {
  name = "lambda-role-terraform"

  assume_role_policy = jsonencode({
    Version = "2012-10-17",
    Statement = [{
      Action    = "sts:AssumeRole",
      Effect    = "Allow",
      Principal = {
        Service = "lambda.amazonaws.com"
      }
    }]
  })
}

resource "aws_iam_role_policy" "lambda_policy" {
  name = "lambda-dynamodb-policy"
  role = aws_iam_role.lambda_role.id

  policy = jsonencode({
    Version = "2012-10-17",
    Statement = [
      {
        Effect   = "Allow",
        Action   = ["dynamodb:*"],
        Resource = "*"
      },
      {
        Effect   = "Allow",
        Action   = ["logs:*"],
        Resource = "*"
      }
    ]
  })
}

resource "aws_dynamodb_table" "authors" {
  name         = "authors"
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "id"

  attribute {
    name = "id"
    type = "S"
  }
}

resource "aws_dynamodb_table" "courses" {
  name         = "courses"
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "id"

  attribute {
    name = "id"
    type = "S"
  }
}

resource "aws_lambda_function" "get_all_authors" {
  function_name    = "get-all-authors"
  handler          = "index.handler"
  runtime          = "nodejs16.x"
  filename         = "lambda/get-all-authors/lambda.zip"
  source_code_hash = filebase64sha256("lambda/get-all-authors/lambda.zip")
  role             = aws_iam_role.lambda_role.arn
}

resource "aws_lambda_function" "get_all_courses" {
  function_name    = "get-all-courses"
  handler          = "index.handler"
  runtime          = "nodejs16.x"
  filename         = "lambda/get-all-courses/lambda.zip"
  source_code_hash = filebase64sha256("lambda/get-all-courses/lambda.zip")
  role             = aws_iam_role.lambda_role.arn
}

resource "aws_lambda_function" "get_course" {
  function_name    = "get-course"
  handler          = "index.handler"
  runtime          = "nodejs16.x"
  filename         = "lambda/get-course/lambda.zip"
  source_code_hash = filebase64sha256("lambda/get-course/lambda.zip")
  role             = aws_iam_role.lambda_role.arn
}

resource "aws_lambda_function" "save_course" {
  function_name    = "save-course"
  handler          = "index.handler"
  runtime          = "nodejs16.x"
  filename         = "lambda/save-course/lambda.zip"
  source_code_hash = filebase64sha256("lambda/save-course/lambda.zip")
  role             = aws_iam_role.lambda_role.arn
}

resource "aws_lambda_function" "update_course" {
  function_name    = "update-course"
  handler          = "index.handler"
  runtime          = "nodejs16.x"
  filename         = "lambda/update-course/lambda.zip"
  source_code_hash = filebase64sha256("lambda/update-course/lambda.zip")
  role             = aws_iam_role.lambda_role.arn
}

resource "aws_lambda_function" "delete_course" {
  function_name    = "delete-course"
  handler          = "index.handler"
  runtime          = "nodejs16.x"
  filename         = "lambda/delete-course/lambda.zip"
  source_code_hash = filebase64sha256("lambda/delete-course/lambda.zip")
  role             = aws_iam_role.lambda_role.arn
}
