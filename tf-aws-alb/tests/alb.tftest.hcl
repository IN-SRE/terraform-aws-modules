mock_provider "aws" {}

run "alb_is_application_type_and_public" {
  command = plan

  variables {
    name               = "test-alb"
    vpc_id             = "vpc-12345678"
    subnets            = ["subnet-aaaa1111", "subnet-bbbb2222"]
    security_group_ids = ["sg-12345678"]
  }

  assert {
    condition     = aws_lb.this.load_balancer_type == "application"
    error_message = "ALB must be of type application."
  }

  assert {
    condition     = aws_lb.this.internal == false
    error_message = "ALB should be internet-facing in this module."
  }
}