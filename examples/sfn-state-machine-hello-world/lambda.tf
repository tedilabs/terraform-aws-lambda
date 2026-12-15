###################################################
# Lambda Function
###################################################

module "lambda_function" {
  source  = "terraform-aws-modules/lambda/aws"
  version = "~> 8.13.4"

  publish = true

  function_name = "example-hello-world"
  source_path   = "${path.root}/function/"
  handler       = "index.lambda_handler"
  runtime       = "python3.8"

  tags = {
    "project" = "terraform-aws-vpc-connectivity-examples"
  }
}
