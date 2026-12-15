###################################################
# CloudWatch Log Group
###################################################

module "log_group" {
  source = "git::https://github.com/tedilabs/terraform-aws-cloudwatch.git//modules/log-group?ref=v0.4.0"

  name = "/aws/vendedlogs/states/hello-world"

  retention_in_days = 1

  tags = {
    "project" = "terraform-aws-lambda-examples"
  }
}
