###################################################
# CloudWatch Log Group
###################################################

module "log_group" {
  source  = "tedilabs/cloudwatch/aws//modules/log-group"
  version = "~> 0.4.0"

  name = "/aws/vendedlogs/states/hello-world"

  retention_in_days = 1

  tags = {
    "project" = "terraform-aws-lambda-examples"
  }
}
