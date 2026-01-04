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
  # api_key = "re_xxxxxxxxxxxxx"
}

resource "resend_template" "welcome_email" {
  name    = "welcome-email"
  subject = "Welcome to {{{COMPANY_NAME}}}!"
  
  html = <<-EOT
    <!DOCTYPE html>
    <html>
      <head>
        <meta charset="utf-8">
        <title>Welcome</title>
      </head>
      <body>
        <h1>Welcome to {{{COMPANY_NAME}}}!</h1>
        <p>Hi {{{USER_NAME}}},</p>
        <p>Thank you for joining us. We're excited to have you on board!</p>
        <p>Best regards,<br>The {{{COMPANY_NAME}}} Team</p>
      </body>
    </html>
  EOT

  text = <<-EOT
    Welcome to {{{COMPANY_NAME}}}!
    
    Hi {{{USER_NAME}}},
    
    Thank you for joining us. We're excited to have you on board!
    
    Best regards,
    The {{{COMPANY_NAME}}} Team
  EOT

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
  value       = resend_template.welcome_email.template_id
  description = "The ID of the created template"
}

output "template_name" {
  value       = resend_template.welcome_email.name
  description = "The name of the created template"
}

