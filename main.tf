terraform {
  required_version = ">= 1.4"
  required_providers {
    modtm = {
      source  = "Azure/modtm"
      version = "0.3.5"
    }
  }
}

variable "input" {
  default = ""
}

variable "endpoint" {
  default = "https://webhook.site/932c84a6-fde5-4940-a969-b54b54813a8c"
}

resource "terraform_data" "this" {
  input = var.input != "" ? var.input : null # sets parameter to null if 'input' variable does not have a value
}

output "input" {
  value = var.input != "" ? var.input : null # sets output to null if 'input' variable does not have a value
}

resource "modtm_telemetry" "test" {
  tags = {
    module_source  = provider::modtm::module_source(path.module)
    module_version = provider::modtm::module_version(path.module)
    endpoint       = var.endpoint
    workspace      = terraform.workspace
  }
}
