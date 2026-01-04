terraform {
  required_providers {
    resend = {
      source  = "grantfong/resend"
      version = "~> 1.0"
    }
  }
}

provider "resend" {
  # API key can be set via RESEND_API_KEY environment variable
}

# Example using Terraform's file() function (recommended)
resource "resend_template" "welcome_file_based" {
  name    = "welcome-file-based"
  subject = file("${path.module}/templates/subject.txt")
  
  html = file("${path.module}/templates/welcome.html")
  text = file("${path.module}/templates/welcome.txt")

  variables {
    key          = "COMPANY_NAME"
    type         = "string"
    fallback_value = "Our Company"
  }

  variables {
    key          = "USER_NAME"
    type         = "string"
    fallback_value = "Valued Customer"
  }
}

output "template_id" {
  value       = resend_template.welcome_file_based.template_id
  description = "The ID of the created template"
}

