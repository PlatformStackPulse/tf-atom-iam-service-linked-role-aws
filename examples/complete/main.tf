module "service_linked_role" {
  source = "../../"

  namespace   = "psp"
  environment = "dev"
  name        = "autoscaling"

  service_name = "autoscaling.amazonaws.com"

  tags = {
    Owner = "platform-engineering"
  }
}

output "arn" {
  description = "ARN of the service-linked role."
  value       = module.service_linked_role.arn
}
