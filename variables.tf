variable "service_name" {
  description = "Exact service principal published by AWS for its default service-linked role, such as `autoscaling.amazonaws.com`."
  type        = string

  validation {
    condition     = can(regex("^[a-z0-9-]+([.][a-z0-9-]+)*[.]amazonaws[.]com$", var.service_name))
    error_message = "Specify an AWS service name such as autoscaling.amazonaws.com."
  }
}
