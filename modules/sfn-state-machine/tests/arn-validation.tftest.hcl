mock_provider "aws" {
  mock_data "aws_iam_role" {
    defaults = { arn = "arn:aws:iam::222222222222:role/example" }
  }
}

mock_provider "telemetry" {}

variables {
  name            = "arn-test"
  telemetry       = { enabled = false }
  resource_group  = { enabled = false }
  definition      = "{\"StartAt\": \"Done\", \"States\": {\"Done\": {\"Type\": \"Succeed\"}}}"
  custom_iam_role = "example"
}

run "logging_disabled" {
  command = plan
}

run "commercial_log_group" {
  command = plan

  variables {
    logging = { enabled = true, cloudwatch = { log_group = "arn:aws:logs:us-east-1:123456789012:log-group:/aws/states/example" } }
  }
}

run "govcloud_log_group" {
  command = plan

  variables {
    logging = { enabled = true, cloudwatch = { log_group = "arn:aws-us-gov:logs:us-gov-west-1:123456789012:log-group:/aws/states/example" } }
  }
}

run "china_log_group" {
  command = plan

  variables {
    logging = { enabled = true, cloudwatch = { log_group = "arn:aws-cn:logs:cn-north-1:123456789012:log-group:/aws/states/example" } }
  }
}

run "empty_log_group" {
  command = plan

  variables {
    logging = { enabled = true, cloudwatch = { log_group = "" } }
  }

  expect_failures = [var.logging]
}

run "malformed" {
  command = plan

  variables {
    logging = { enabled = true, cloudwatch = { log_group = "not-an-arn" } }
  }

  expect_failures = [var.logging]
}

run "wrong_service" {
  command = plan

  variables {
    logging = { enabled = true, cloudwatch = { log_group = "arn:aws:s3:us-east-1:123456789012:log-group:example" } }
  }

  expect_failures = [var.logging]
}

run "wrong_resource" {
  command = plan

  variables {
    logging = { enabled = true, cloudwatch = { log_group = "arn:aws:logs:us-east-1:123456789012:log-stream:example" } }
  }

  expect_failures = [var.logging]
}

run "wildcard_suffix" {
  command = plan

  variables {
    logging = { enabled = true, cloudwatch = { log_group = "arn:aws:logs:us-east-1:123456789012:log-group:example:*" } }
  }

  expect_failures = [var.logging]
}
