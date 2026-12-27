# Unit tests: mocked AWS provider, plan only, no credentials.
# Run with: terraform test -test-directory=tests/unit
#
# The ARN and name are assigned by AWS and unknown at plan time, so they are
# asserted only when the module is disabled.

mock_provider "aws" {}

variables {
  namespace = "eg"
  stage     = "test"
  name      = "thing"

  service_name = "autoscaling.amazonaws.com"
}

run "creates_when_enabled" {
  command = plan

  assert {
    condition     = output.enabled == true
    error_message = "The module should be enabled by default."
  }

  assert {
    condition     = length(aws_iam_service_linked_role.this) == 1
    error_message = "Exactly one service-linked role should be planned."
  }

  assert {
    condition     = output.service_name == "autoscaling.amazonaws.com"
    error_message = "service_name should be passed to the role unchanged."
  }

  assert {
    condition     = aws_iam_service_linked_role.this[0].tags["Name"] == "eg-test-thing"
    error_message = "The role should carry the tf-label tags."
  }
}

run "disabled_creates_nothing" {
  command = plan

  variables {
    enabled = false
  }

  assert {
    condition     = length(aws_iam_service_linked_role.this) == 0
    error_message = "No role should be planned when disabled."
  }

  assert {
    condition     = output.enabled == false && output.arn == null && output.name == null && output.service_name == null
    error_message = "Role outputs should be null when disabled."
  }
}

run "accepts_multi_label_service_name" {
  command = plan

  variables {
    service_name = "dynamodb.application-autoscaling.amazonaws.com"
  }

  assert {
    condition     = output.service_name == "dynamodb.application-autoscaling.amazonaws.com"
    error_message = "Service names with several labels should be accepted."
  }
}

run "rejects_short_service_name" {
  command = plan

  variables {
    service_name = "autoscaling"
  }

  expect_failures = [var.service_name]
}

run "rejects_other_domains" {
  command = plan

  variables {
    service_name = "autoscaling.amazonaws.com.example.org"
  }

  expect_failures = [var.service_name]
}
