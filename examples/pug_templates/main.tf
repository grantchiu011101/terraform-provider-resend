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

# Automatically compile Pug templates before creating the resource
# This runs on every terraform apply/plan to ensure templates are up to date
resource "null_resource" "compile_pug" {
  # Trigger recompilation when Pug source files change
  triggers = {
    pug_files = join(",", [
      filesha256("${path.module}/templates/subject.pug"),
      filesha256("${path.module}/templates/welcome.pug"),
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

# Use compiled Pug templates
# Terraform will automatically compile Pug files before creating this resource
resource "resend_template" "welcome_pug" {
  # Ensure Pug templates are compiled first
  depends_on = [null_resource.compile_pug]
  
  name    = "welcome-pug"
  # Compiled from subject.pug
  subject = file("${path.module}/templates/compiled/subject.html")
  
  # Compiled from welcome.pug
  html = file("${path.module}/templates/compiled/welcome.html")
  
  # Plain text file (not compiled from Pug)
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
  value       = resend_template.welcome_pug.template_id
  description = "The ID of the created template"
}

