# Terraform Provider for Resend

[![GitHub release](https://img.shields.io/github/release/grantfong/terraform-provider-resend.svg)](https://github.com/grantfong/terraform-provider-resend/releases)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

A [Terraform](https://www.terraform.io) provider for managing [Resend.com](https://resend.com) resources. This provider allows you to manage email templates and other Resend resources as infrastructure as code.

## Features

- ✅ **Template Management**: Create, read, update, and delete email templates
- ✅ **Variable Support**: Define template variables with types and fallback values
- ✅ **Full CRUD Operations**: Complete lifecycle management for Resend resources
- ✅ **Infrastructure as Code**: Manage your email templates alongside your infrastructure

## Requirements

- [Terraform](https://www.terraform.io/downloads.html) >= 1.0
- [Go](https://golang.org/doc/install) >= 1.21 (to build the provider plugin)
- A [Resend.com](https://resend.com) account with an API key

## Installation

### Using Terraform Registry (Recommended)

Add the provider to your Terraform configuration:

```hcl
terraform {
  required_providers {
    resend = {
      source  = "grantfong/resend"
      version = "~> 1.0"
    }
  }
}
```

Then run:
```bash
terraform init
```

### Building from Source

If you want to build the provider from source:

1. Clone the repository:
```bash
git clone https://github.com/grantfong/terraform-provider-resend.git
cd terraform-provider-resend
```

2. Build the provider:
```bash
go build -o terraform-provider-resend
```

3. Install the provider locally:
```bash
make install
```

Or manually:
```bash
mkdir -p ~/.terraform.d/plugins/registry.terraform.io/grantfong/resend/1.0.0/$(go env GOOS)_$(go env GOARCH)
cp terraform-provider-resend ~/.terraform.d/plugins/registry.terraform.io/grantfong/resend/1.0.0/$(go env GOOS)_$(go env GOARCH)/
```

## Quick Start

1. **Get your Resend API key** from the [Resend Dashboard](https://resend.com/api-keys)

2. **Set up your Terraform configuration**:

```hcl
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

resource "resend_template" "welcome" {
  name    = "welcome-email"
  subject = "Welcome to {{{COMPANY_NAME}}}!"
  
  html = <<-EOT
    <h1>Welcome {{{USER_NAME}}}!</h1>
    <p>Thank you for joining {{{COMPANY_NAME}}}.</p>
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
```

3. **Initialize and apply**:

```bash
export RESEND_API_KEY="re_xxxxxxxxxxxxx"
terraform init
terraform plan
terraform apply
```

## Configuration

### Provider Configuration

The provider can be configured with your Resend API key in two ways:

**Option 1: Environment Variable (Recommended)**
```bash
export RESEND_API_KEY="re_xxxxxxxxxxxxx"
```

**Option 2: Provider Block**
```hcl
provider "resend" {
  api_key = "re_xxxxxxxxxxxxx"
}
```

> **Security Note**: Never commit API keys to version control. Use environment variables or Terraform's variable system with sensitive variables.

## Resources

### `resend_template`

Manages an email template in Resend. Templates can include HTML, plain text, and subject lines with support for dynamic variables.

#### Example Usage

```hcl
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
      <body>
        <h1>Thank you for your order!</h1>
        <p>Order Number: {{{ORDER_NUMBER}}}</p>
        <p>Total: ${{{TOTAL}}}</p>
      </body>
    </html>
  EOT

  text = <<-EOT
    Thank you for your order!
    
    Order Number: {{{ORDER_NUMBER}}}
    Total: ${{{TOTAL}}}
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
}
```

> **Important**: Resend uses triple curly braces `{{{VARIABLE_NAME}}}` for template variables in HTML/text content, not double curly braces `{{VARIABLE_NAME}}`.

#### Argument Reference

The following arguments are supported:

| Name | Type | Required | Description |
|------|------|----------|-------------|
| `name` | `string` | Yes | The name of the template. Must be unique within your Resend account. |
| `html` | `string` | No | The HTML content of the email template. Can be inline HTML, a file path, or use Terraform's `file()` function. Supports template variables using `{{{VARIABLE_NAME}}}` syntax. |
| `text` | `string` | No | The plain text content of the email template. Can be inline text, a file path, or use Terraform's `file()` function. Supports template variables using `{{{VARIABLE_NAME}}}` syntax. |
| `subject` | `string` | No | The subject line of the email template. Can be inline text, a file path, or use Terraform's `file()` function. Supports template variables using `{{{VARIABLE_NAME}}}` syntax. |
| `variables` | `list(object)` | No | List of variables used in the template. Each variable object contains: |
| `variables[].key` | `string` | Yes | The variable key (name) used in the template. |
| `variables[].type` | `string` | Yes | The variable type. Valid values: `"string"`, `"number"`, `"boolean"`. |
| `variables[].fallback_value` | `string` | No | The fallback value to use if the variable is not provided when sending the email. |

#### Attributes Reference

The following attributes are exported:

| Name | Type | Description |
|------|------|-------------|
| `template_id` | `string` | The unique identifier of the template in Resend. |
| `created_at` | `string` | The timestamp when the template was created (ISO 8601 format). |

#### Import

Templates can be imported using the template ID:

```bash
terraform import resend_template.example tmpl_xxxxxxxxxxxxx
```

## Examples

This repository includes several example configurations:

- **[Basic Welcome Email](./examples/basic/)** - Simple template with variables
- **[Order Confirmation](./examples/order_confirmation/)** - E-commerce order confirmation template
- **[Password Reset](./examples/password_reset/)** - Password reset email template
- **[Newsletter](./examples/newsletter/)** - Newsletter template with multiple variables
- **[File-Based Templates](./examples/file_based/)** - Using external HTML/text files with `file()` function
- **[Pug Templates](./examples/pug_templates/)** - Using Pug template engine with pre-compilation

See the [examples](./examples/) directory for complete, working examples.

## Using External Files

Instead of embedding HTML/text directly in Terraform configuration, you can use external files for better maintainability and tooling support.

### Using Terraform's `file()` Function (Recommended)

```hcl
resource "resend_template" "example" {
  name    = "example"
  subject = file("${path.module}/templates/subject.txt")
  html    = file("${path.module}/templates/template.html")
  text    = file("${path.module}/templates/template.txt")
  
  variables {
    key          = "USER_NAME"
    type         = "string"
    fallback_value = "Guest"
  }
}
```

**Benefits:**
- ✅ Better editor support (syntax highlighting, formatting)
- ✅ Separation of concerns (designers can work on HTML files)
- ✅ Better version control (cleaner diffs)
- ✅ Evaluated at plan time with clear error messages
- ✅ Works with Terraform modules using `path.module`

See the [file-based example](./examples/file_based/) for a complete example.

### Using Pug Templates

You can use [Pug](https://pugjs.org/) template engine by pre-compiling Pug files to HTML:

```bash
# Install Pug CLI
npm install -g pug-cli

# Compile Pug templates
pug templates/*.pug -o templates/compiled --pretty
```

Then use the compiled HTML in Terraform:

```hcl
resource "resend_template" "example" {
  name = "example"
  html = file("${path.module}/templates/compiled/template.html")
}
```

See the [Pug templates example](./examples/pug_templates/) for a complete setup with Makefile automation.

## Template Variables

Resend templates support dynamic variables that can be replaced when sending emails. Variables are defined in the `variables` block and referenced in template content using triple curly braces.

### Variable Types

- **`string`**: Text values
- **`number`**: Numeric values
- **`boolean`**: True/false values

### Example

```hcl
resource "resend_template" "example" {
  name = "example-template"
  
  html = <<-EOT
    <h1>Hello {{{USER_NAME}}}!</h1>
    <p>You have {{{ITEM_COUNT}}} items in your cart.</p>
    <p>Total: ${{{TOTAL}}}</p>
  EOT

  variables {
    key          = "USER_NAME"
    type         = "string"
    fallback_value = "Guest"
  }

  variables {
    key          = "ITEM_COUNT"
    type         = "number"
    fallback_value = "0"
  }

  variables {
    key          = "TOTAL"
    type         = "number"
    fallback_value = "0.00"
  }
}
```

## Development

### Prerequisites

- Go >= 1.21
- Terraform >= 1.0
- Make (optional, for using Makefile commands)

### Building the Provider

```bash
# Using Make
make build

# Or directly with Go
go build -o terraform-provider-resend
```

### Running Tests

```bash
# Using Make
make test

# Or directly with Go
go test ./...
```

### Generating Documentation

The provider documentation is automatically generated using `tfplugindocs`:

```bash
# Using Make
make docs

# Or directly
go install github.com/hashicorp/terraform-plugin-docs/cmd/tfplugindocs@latest
tfplugindocs generate --provider-name resend
```

### Code Formatting

```bash
# Using Make
make fmt

# Or directly with Go
go fmt ./...
```

## Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add some amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

Please make sure to:
- Follow the existing code style
- Add tests for new functionality
- Update documentation as needed
- Run `make fmt` and `make test` before submitting

## GitHub Actions

This repository includes GitHub Actions workflows for:

- **Test**: Runs tests on push and pull requests
- **Release**: Automatically builds and releases the provider when a version tag is pushed
- **Documentation**: Automatically generates and commits documentation when provider code changes

### Releasing a New Version

1. Create and push a version tag:
   ```bash
   git tag -a v1.0.0 -m "Release v1.0.0"
   git push origin v1.0.0
   ```

2. The release workflow will automatically:
   - Build binaries for all supported platforms
   - Generate SHA256SUMS and sign with GPG
   - Generate and commit documentation
   - Create a GitHub release

3. The Terraform Registry will automatically detect the new release

See [RELEASE.md](./RELEASE.md) for detailed release instructions.

## Troubleshooting

### Common Issues

**Error: "api_key is required"**
- Make sure you've set the `RESEND_API_KEY` environment variable or provided it in the provider configuration
- Verify your API key is valid in the Resend dashboard

**Error: "template not found"**
- Check that the template ID is correct
- Verify you're using the correct API key for the account that owns the template

**Template variables not working**
- Ensure you're using triple curly braces: `{{{VARIABLE_NAME}}}`
- Verify variable names match exactly (case-sensitive)
- Check that variables are defined in the `variables` block

## License

This project is licensed under the MIT License - see the [LICENSE](./LICENSE) file for details.

## Support

- **Issues**: [GitHub Issues](https://github.com/grantfong/terraform-provider-resend/issues)
- **Resend Documentation**: [Resend Docs](https://resend.com/docs)
- **Terraform Documentation**: [Terraform Docs](https://www.terraform.io/docs)

## Acknowledgments

- Built with the [Terraform Plugin SDK](https://github.com/hashicorp/terraform-plugin-sdk)
- Uses the [Resend Go SDK](https://github.com/resend/resend-go)
