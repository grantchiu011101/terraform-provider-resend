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

resource "resend_template" "order_confirmation" {
  name    = "order-confirmation"
  subject = "Order Confirmation - Order #{{{ORDER_NUMBER}}}"
  
  html = <<-EOT
    <!DOCTYPE html>
    <html>
      <head>
        <meta charset="utf-8">
        <title>Order Confirmation</title>
      </head>
      <body style="font-family: Arial, sans-serif; max-width: 600px; margin: 0 auto; padding: 20px;">
        <h1 style="color: #333;">Thank you for your order!</h1>
        <div style="background-color: #f5f5f5; padding: 15px; border-radius: 5px; margin: 20px 0;">
          <p><strong>Order Number:</strong> {{{ORDER_NUMBER}}}</p>
          <p><strong>Total Amount:</strong> ${{{TOTAL}}}</p>
          <p><strong>Items:</strong> {{{ITEM_COUNT}}}</p>
        </div>
        <p>Your order has been received and is being processed.</p>
        <p>You will receive a shipping confirmation email once your order ships.</p>
        <p>Thank you for shopping with us!</p>
      </body>
    </html>
  EOT

  variables {
    key          = "ORDER_NUMBER"
    type         = "string"
    fallback_value = "N/A"
  }

  variables {
    key          = "TOTAL"
    type         = "number"
    fallback_value = "0.00"
  }

  variables {
    key          = "ITEM_COUNT"
    type         = "number"
    fallback_value = "0"
  }
}

output "order_template_id" {
  value       = resend_template.order_confirmation.template_id
  description = "The ID of the order confirmation template"
}

