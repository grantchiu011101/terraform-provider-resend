terraform {
  required_providers {
    resend = {
      source  = "grantfong/resend"
      version = "~> 1.0"
    }
    null = {
      source  = "hashicorp/null"
      version = "~> 3.0"
    }
  }
}

provider "resend" {
  # API key can be set via RESEND_API_KEY environment variable
}

# Example 1: Using HTML file with file() function
resource "resend_template" "html_file_example" {
  name    = "html-file-example"
  subject = "Welcome from HTML file"
  
  # Import HTML from external file
  html = file("${path.module}/templates/welcome.html")
  
  # Import text from external file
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

# Example 2: Using TXT file for subject line
resource "resend_template" "txt_file_example" {
  name = "txt-file-example"
  
  # Import subject from TXT file
  subject = file("${path.module}/templates/subject.txt")
  
  html = file("${path.module}/templates/email.html")
  text = file("${path.module}/templates/email.txt")

  variables {
    key          = "ORDER_NUMBER"
    type         = "string"
    fallback_value = "N/A"
  }
}

# Example 3: Using compiled Pug template
# Automatically compile Pug templates before creating the resource
resource "null_resource" "compile_pug_templates" {
  # Trigger recompilation when Pug source files change
  triggers = {
    pug_files = join(",", [
      for file in fileset("${path.module}/templates", "*.pug") : filesha256("${path.module}/templates/${file}")
    ])
  }

  provisioner "local-exec" {
    command = <<-EOT
      # Check if Pug CLI is installed
      if ! command -v pug &> /dev/null; then
        echo "Installing Pug CLI..."
        npm install -g pug-cli
      fi
      
      # Create compiled directory
      mkdir -p ${path.module}/templates/compiled
      
      # Compile Pug templates
      echo "Compiling Pug templates..."
      pug ${path.module}/templates/*.pug -o ${path.module}/templates/compiled --pretty
      
      echo "Pug templates compiled successfully!"
    EOT
  }
}

resource "resend_template" "pug_file_example" {
  # Ensure Pug templates are compiled first
  depends_on = [null_resource.compile_pug_templates]
  
  name = "pug-file-example"
  
  # Import compiled HTML from Pug template
  subject = file("${path.module}/templates/compiled/subject.html")
  html    = file("${path.module}/templates/compiled/welcome.html")
  # Plain text file (not compiled from Pug)
  text    = file("${path.module}/templates/welcome.txt")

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

# Example 4: Mixing inline and file-based content
resource "resend_template" "mixed_example" {
  name = "mixed-example"
  
  # Subject from file
  subject = file("${path.module}/templates/subject.txt")
  
  # HTML from file
  html = file("${path.module}/templates/welcome.html")
  
  # Text inline (or could also be from file)
  text = <<-EOT
    Welcome to {{{COMPANY_NAME}}}!
    
    Hi {{{USER_NAME}}},
    
    This is inline text content.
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

output "html_file_template_id" {
  value       = resend_template.html_file_example.template_id
  description = "The ID of the HTML file-based template"
}

output "txt_file_template_id" {
  value       = resend_template.txt_file_example.template_id
  description = "The ID of the TXT file-based template"
}

output "pug_file_template_id" {
  value       = resend_template.pug_file_example.template_id
  description = "The ID of the Pug file-based template"
}

