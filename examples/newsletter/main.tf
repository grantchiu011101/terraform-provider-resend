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

resource "resend_template" "newsletter" {
  name    = "newsletter"
  subject = "{{{NEWSLETTER_TITLE}}} - {{{DATE}}}"
  
  html = <<-EOT
    <!DOCTYPE html>
    <html>
      <head>
        <meta charset="utf-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Newsletter</title>
      </head>
      <body style="font-family: Arial, sans-serif; max-width: 600px; margin: 0 auto; padding: 20px; background-color: #f4f4f4;">
        <div style="background-color: white; padding: 30px; border-radius: 8px; box-shadow: 0 2px 4px rgba(0,0,0,0.1);">
          <header style="border-bottom: 2px solid #007bff; padding-bottom: 20px; margin-bottom: 30px;">
            <h1 style="color: #007bff; margin: 0;">{{{NEWSLETTER_TITLE}}}</h1>
            <p style="color: #666; margin: 5px 0 0 0; font-size: 14px;">{{{DATE}}}</p>
          </header>
          
          <main>
            <h2 style="color: #333;">Featured Article</h2>
            <h3 style="color: #007bff;">{{{FEATURED_TITLE}}}</h3>
            <p style="color: #555; line-height: 1.6;">{{{FEATURED_SUMMARY}}}</p>
            <a href="{{{FEATURED_LINK}}}" style="color: #007bff; text-decoration: none; font-weight: bold;">Read more →</a>
            
            <hr style="border: none; border-top: 1px solid #eee; margin: 30px 0;">
            
            <h2 style="color: #333;">Latest Updates</h2>
            <ul style="list-style: none; padding: 0;">
              <li style="margin-bottom: 15px; padding-left: 20px; position: relative;">
                <span style="position: absolute; left: 0; color: #007bff;">•</span>
                <strong>{{{UPDATE_1_TITLE}}}</strong>
                <p style="color: #666; margin: 5px 0; font-size: 14px;">{{{UPDATE_1_DESCRIPTION}}}</p>
              </li>
              <li style="margin-bottom: 15px; padding-left: 20px; position: relative;">
                <span style="position: absolute; left: 0; color: #007bff;">•</span>
                <strong>{{{UPDATE_2_TITLE}}}</strong>
                <p style="color: #666; margin: 5px 0; font-size: 14px;">{{{UPDATE_2_DESCRIPTION}}}</p>
              </li>
              <li style="margin-bottom: 15px; padding-left: 20px; position: relative;">
                <span style="position: absolute; left: 0; color: #007bff;">•</span>
                <strong>{{{UPDATE_3_TITLE}}}</strong>
                <p style="color: #666; margin: 5px 0; font-size: 14px;">{{{UPDATE_3_DESCRIPTION}}}</p>
              </li>
            </ul>
            
            <hr style="border: none; border-top: 1px solid #eee; margin: 30px 0;">
            
            <div style="background-color: #f8f9fa; padding: 20px; border-radius: 5px; text-align: center;">
              <h3 style="color: #333; margin-top: 0;">Stats This Week</h3>
              <div style="display: flex; justify-content: space-around; flex-wrap: wrap;">
                <div style="margin: 10px;">
                  <div style="font-size: 24px; font-weight: bold; color: #007bff;">{{{STAT_NEW_USERS}}}</div>
                  <div style="font-size: 12px; color: #666;">New Users</div>
                </div>
                <div style="margin: 10px;">
                  <div style="font-size: 24px; font-weight: bold; color: #007bff;">{{{STAT_TOTAL_USERS}}}</div>
                  <div style="font-size: 12px; color: #666;">Total Users</div>
                </div>
                <div style="margin: 10px;">
                  <div style="font-size: 24px; font-weight: bold; color: #007bff;">{{{STAT_GROWTH_PERCENT}}}%</div>
                  <div style="font-size: 12px; color: #666;">Growth</div>
                </div>
              </div>
            </div>
          </main>
          
          <footer style="margin-top: 30px; padding-top: 20px; border-top: 1px solid #eee; text-align: center;">
            <p style="color: #999; font-size: 12px; margin: 5px 0;">
              You're receiving this because you subscribed to {{{COMPANY_NAME}}} newsletter.
            </p>
            <p style="color: #999; font-size: 12px; margin: 5px 0;">
              <a href="{{{UNSUBSCRIBE_LINK}}}" style="color: #007bff;">Unsubscribe</a> | 
              <a href="{{{PREFERENCES_LINK}}}" style="color: #007bff;">Update Preferences</a>
            </p>
            <p style="color: #999; font-size: 11px; margin-top: 15px;">
              © {{{YEAR}}} {{{COMPANY_NAME}}}. All rights reserved.
            </p>
          </footer>
        </div>
      </body>
    </html>
  EOT

  text = <<-EOT
    {{{NEWSLETTER_TITLE}}}
    {{{DATE}}}
    
    FEATURED ARTICLE
    {{{FEATURED_TITLE}}}
    {{{FEATURED_SUMMARY}}}
    Read more: {{{FEATURED_LINK}}}
    
    LATEST UPDATES
    • {{{UPDATE_1_TITLE}}}
      {{{UPDATE_1_DESCRIPTION}}}
    
    • {{{UPDATE_2_TITLE}}}
      {{{UPDATE_2_DESCRIPTION}}}
    
    • {{{UPDATE_3_TITLE}}}
      {{{UPDATE_3_DESCRIPTION}}}
    
    STATS THIS WEEK
    New Users: {{{STAT_NEW_USERS}}}
    Total Users: {{{STAT_TOTAL_USERS}}}
    Growth: {{{STAT_GROWTH_PERCENT}}}%
    
    ---
    You're receiving this because you subscribed to {{{COMPANY_NAME}}} newsletter.
    Unsubscribe: {{{UNSUBSCRIBE_LINK}}}
    Update Preferences: {{{PREFERENCES_LINK}}}
    
    © {{{YEAR}}} {{{COMPANY_NAME}}}. All rights reserved.
  EOT

  variables {
    key          = "NEWSLETTER_TITLE"
    type         = "string"
    fallback_value = "Monthly Newsletter"
  }

  variables {
    key          = "DATE"
    type         = "string"
    fallback_value = "January 2024"
  }

  variables {
    key          = "FEATURED_TITLE"
    type         = "string"
    fallback_value = "Featured Article Title"
  }

  variables {
    key          = "FEATURED_SUMMARY"
    type         = "string"
    fallback_value = "Summary of the featured article..."
  }

  variables {
    key          = "FEATURED_LINK"
    type         = "string"
    fallback_value = "https://example.com/article"
  }

  variables {
    key          = "UPDATE_1_TITLE"
    type         = "string"
    fallback_value = "Update 1"
  }

  variables {
    key          = "UPDATE_1_DESCRIPTION"
    type         = "string"
    fallback_value = "Description of update 1"
  }

  variables {
    key          = "UPDATE_2_TITLE"
    type         = "string"
    fallback_value = "Update 2"
  }

  variables {
    key          = "UPDATE_2_DESCRIPTION"
    type         = "string"
    fallback_value = "Description of update 2"
  }

  variables {
    key          = "UPDATE_3_TITLE"
    type         = "string"
    fallback_value = "Update 3"
  }

  variables {
    key          = "UPDATE_3_DESCRIPTION"
    type         = "string"
    fallback_value = "Description of update 3"
  }

  variables {
    key          = "STAT_NEW_USERS"
    type         = "number"
    fallback_value = "0"
  }

  variables {
    key          = "STAT_TOTAL_USERS"
    type         = "number"
    fallback_value = "0"
  }

  variables {
    key          = "STAT_GROWTH_PERCENT"
    type         = "number"
    fallback_value = "0"
  }

  variables {
    key          = "COMPANY_NAME"
    type         = "string"
    fallback_value = "Our Company"
  }

  variables {
    key          = "UNSUBSCRIBE_LINK"
    type         = "string"
    fallback_value = "https://example.com/unsubscribe"
  }

  variables {
    key          = "PREFERENCES_LINK"
    type         = "string"
    fallback_value = "https://example.com/preferences"
  }

  variables {
    key          = "YEAR"
    type         = "number"
    fallback_value = "2024"
  }
}

output "newsletter_template_id" {
  value       = resend_template.newsletter.template_id
  description = "The ID of the newsletter template"
}

