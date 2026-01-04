# Terraform Provider for Resend - Examples

This directory contains example Terraform configurations demonstrating how to use the Resend provider to manage email templates.

## Available Examples

### 1. Basic Welcome Email (`basic/`)

A simple welcome email template with minimal configuration. Perfect for getting started.

**Features:**
- Simple HTML and text versions
- Two template variables (company name, user name)
- Clean, minimal design

**Use Case:** User onboarding, account creation confirmations

### 2. Order Confirmation (`order_confirmation/`)

An e-commerce order confirmation email template with order details.

**Features:**
- Professional e-commerce design
- Order number, total, and item count variables
- Responsive layout

**Use Case:** E-commerce order confirmations, purchase receipts

### 3. Password Reset (`password_reset/`)

A secure password reset email template with expiry information.

**Features:**
- Security-focused design
- Reset link with expiry time
- Clear instructions
- HTML and text versions

**Use Case:** Password reset flows, account recovery

### 4. Newsletter (`newsletter/`)

A comprehensive newsletter template with multiple sections.

**Features:**
- Featured article section
- Latest updates list
- Statistics dashboard
- Footer with unsubscribe links
- Multiple template variables

**Use Case:** Monthly newsletters, product updates, company announcements

### 5. File-Based Templates (`file_based/`)

Demonstrates using external HTML and text files instead of embedding content in Terraform.

**Features:**
- External HTML/text files
- Using Terraform's `file()` function
- Better separation of concerns
- Improved editor support

**Use Case:** When you want to manage templates as separate files for better tooling and collaboration

### 6. Pug Templates (`pug_templates/`)

Shows how to use Pug template engine with pre-compilation workflow.

**Features:**
- Pug template syntax
- Makefile for compilation
- Watch mode for development
- Cleaner, more maintainable templates

**Use Case:** When you prefer Pug's clean syntax over HTML and want template inheritance/features

### 7. File Imports (`file_imports/`)

Comprehensive example showing all file import methods: HTML files, TXT files, and Pug templates.

**Features:**
- HTML file import examples
- TXT file import examples
- Pug template compilation and import
- Mixed inline/file-based approach
- Complete Makefile for Pug compilation
- Multiple template examples in one place

**Use Case:** Learning all file import methods, reference implementation for file-based templates

## Getting Started

1. **Choose an example** that matches your use case

2. **Navigate to the example directory**:
   ```bash
   cd examples/basic  # or any other example
   ```

3. **Set your Resend API key**:
   ```bash
   export RESEND_API_KEY="re_xxxxxxxxxxxxx"
   ```

4. **Initialize Terraform**:
   ```bash
   terraform init
   ```

5. **Review the plan**:
   ```bash
   terraform plan
   ```

6. **Apply the configuration**:
   ```bash
   terraform apply
   ```

## Customizing Examples

All examples can be customized to fit your needs:

1. **Modify template content**: 
   - For inline templates: Edit the `html` and `text` fields in `main.tf`
   - For file-based: Edit the HTML/text files and use `file()` function
   - For Pug: Edit `.pug` files, compile with `make compile-pug`
2. **Add/remove variables**: Update the `variables` blocks
3. **Change template name**: Modify the `name` field
4. **Update styling**: Adjust inline CSS in the HTML content or external CSS files

## Using External Files

### Option 1: Terraform's `file()` Function (Recommended)

```hcl
resource "resend_template" "example" {
  name    = "example"
  subject = file("${path.module}/templates/subject.txt")
  html    = file("${path.module}/templates/template.html")
  text    = file("${path.module}/templates/template.txt")
}
```

**Benefits:**
- Evaluated at plan time
- Better error messages
- Works with Terraform modules
- Path resolution using `path.module`

### Option 2: Direct File Paths

```hcl
resource "resend_template" "example" {
  name = "example"
  html = "./templates/template.html"  # Relative path
  # or
  html = "/absolute/path/to/template.html"  # Absolute path
}
```

**Note:** Direct file paths are less reliable. Use `file()` function when possible.

## Template Variable Syntax

Resend uses triple curly braces for template variables:

```html
<h1>Welcome {{{USER_NAME}}}!</h1>
```

**Important:** Use `{{{VARIABLE_NAME}}}` not `{{VARIABLE_NAME}}`

## Sending Emails with Templates

After creating a template with Terraform, you can use it to send emails via the Resend API:

### JavaScript/TypeScript

```javascript
import { Resend } from 'resend';

const resend = new Resend('re_xxxxxxxxxxxxx');

await resend.emails.send({
  from: '[email protected]',
  to: '[email protected]',
  template: {
    id: 'tmpl_xxxxxxxxxxxxx', // Use template_id from Terraform output
    variables: {
      USER_NAME: 'John Doe',
      COMPANY_NAME: 'My Company'
    }
  }
});
```

### Python

```python
import resend

resend.api_key = "re_xxxxxxxxxxxxx"

resend.Emails.send({
    "from": "[email protected]",
    "to": "[email protected]",
    "template": {
        "id": "tmpl_xxxxxxxxxxxxx",  # Use template_id from Terraform output
        "variables": {
            "USER_NAME": "John Doe",
            "COMPANY_NAME": "My Company"
        }
    }
})
```

### Go

```go
import "github.com/resend/resend-go/v2"

client := resend.NewClient("re_xxxxxxxxxxxxx")

params := &resend.SendEmailRequest{
    From:    "[email protected]",
    To:      []string{"[email protected]"},
    Template: &resend.Template{
        ID: "tmpl_xxxxxxxxxxxxx", // Use template_id from Terraform output
        Variables: map[string]interface{}{
            "USER_NAME":    "John Doe",
            "COMPANY_NAME": "My Company",
        },
    },
}

sent, err := client.Emails.Send(params)
```

## Best Practices

1. **Use environment variables** for API keys - never commit them to version control
2. **Test templates** before deploying to production
3. **Use fallback values** for all template variables
4. **Keep templates versioned** in your Terraform configuration
5. **Document your variables** so team members understand what each template needs

## Need Help?

- Check the [main README](../README.md) for detailed documentation
- Review the [Resend API documentation](https://resend.com/docs)
- Open an issue on [GitHub](https://github.com/grantfong/terraform-provider-resend/issues)

