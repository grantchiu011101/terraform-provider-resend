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

resource "resend_template" "password_reset" {
  name    = "password-reset"
  subject = "Reset your password for {{{APP_NAME}}}"
  
  html = <<-EOT
    <!DOCTYPE html>
    <html>
      <head>
        <meta charset="utf-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Password Reset</title>
      </head>
      <body style="font-family: Arial, sans-serif; max-width: 600px; margin: 0 auto; padding: 20px; background-color: #f4f4f4;">
        <div style="background-color: white; padding: 30px; border-radius: 8px; box-shadow: 0 2px 4px rgba(0,0,0,0.1);">
          <h1 style="color: #333; margin-top: 0;">Password Reset Request</h1>
          <p>Hi {{{USER_NAME}}},</p>
          <p>We received a request to reset your password for your {{{APP_NAME}}} account.</p>
          <p>Click the button below to reset your password:</p>
          <div style="text-align: center; margin: 30px 0;">
            <a href="{{{RESET_LINK}}}" style="background-color: #007bff; color: white; padding: 12px 24px; text-decoration: none; border-radius: 5px; display: inline-block;">Reset Password</a>
          </div>
          <p style="color: #666; font-size: 14px;">Or copy and paste this link into your browser:</p>
          <p style="color: #666; font-size: 12px; word-break: break-all;">{{{RESET_LINK}}}</p>
          <p style="color: #666; font-size: 14px; margin-top: 30px;">This link will expire in {{{EXPIRY_MINUTES}}} minutes.</p>
          <p style="color: #666; font-size: 14px;">If you didn't request a password reset, please ignore this email.</p>
          <hr style="border: none; border-top: 1px solid #eee; margin: 30px 0;">
          <p style="color: #999; font-size: 12px; margin: 0;">This is an automated message from {{{APP_NAME}}}. Please do not reply to this email.</p>
        </div>
      </body>
    </html>
  EOT

  text = <<-EOT
    Password Reset Request
    
    Hi {{{USER_NAME}}},
    
    We received a request to reset your password for your {{{APP_NAME}}} account.
    
    Click the link below to reset your password:
    {{{RESET_LINK}}}
    
    This link will expire in {{{EXPIRY_MINUTES}}} minutes.
    
    If you didn't request a password reset, please ignore this email.
    
    ---
    This is an automated message from {{{APP_NAME}}}. Please do not reply to this email.
  EOT

  variables {
    key          = "USER_NAME"
    type         = "string"
    fallback_value = "User"
  }

  variables {
    key          = "APP_NAME"
    type         = "string"
    fallback_value = "Our App"
  }

  variables {
    key          = "RESET_LINK"
    type         = "string"
    fallback_value = "#"
  }

  variables {
    key          = "EXPIRY_MINUTES"
    type         = "number"
    fallback_value = "60"
  }
}

output "password_reset_template_id" {
  value       = resend_template.password_reset.template_id
  description = "The ID of the password reset template"
}

output "password_reset_template_name" {
  value       = resend_template.password_reset.name
  description = "The name of the password reset template"
}

