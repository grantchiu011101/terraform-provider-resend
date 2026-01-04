# Terraform Provider for Resend

A Terraform provider for managing [Resend.com](https://resend.com) resources, including email templates.

## Features

- **Template Management**: Create, read, update, and delete email templates
- **Variable Support**: Define template variables with types and fallback values
- **Full CRUD Operations**: Complete lifecycle management for Resend resources

## Requirements

- [Terraform](https://www.terraform.io/downloads.html) >= 1.0
- [Go](https://golang.org/doc/install) >= 1.21 (to build the provider plugin)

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

### Building from Source

1. Clone the repository:
```bash
git clone https://github.com/grantfong/terraform-provider-resend
cd terraform-provider-resend
```

2. Build the provider:
```bash
go build -o terraform-provider-resend
```

3. Install the provider:
```bash
mkdir -p ~/.terraform.d/plugins/registry.terraform.io/grantfong/resend/1.0.0/darwin_amd64
cp terraform-provider-resend ~/.terraform.d/plugins/registry.terraform.io/grantfong/resend/1.0.0/darwin_amd64/
```

## Configuration

### Provider Configuration

Configure the provider with your Resend API key:

```hcl
provider "resend" {
  api_key = "re_xxxxxxxxxxxxx" # Or use RESEND_API_KEY environment variable
}
```

You can also set the API key via environment variable:
```bash
export RESEND_API_KEY="re_xxxxxxxxxxxxx"
```

## Resources

### `resend_template`

Manages an email template in Resend.

#### Example Usage

```hcl
resource "resend_template" "order_confirmation" {
  name    = "order-confirmation"
  subject = "Order Confirmation - Order #{{{ORDER_NUMBER}}}"
  html    = <<-EOT
    <html>
      <body>
        <h1>Thank you for your order!</h1>
        <p>Order Number: {{{ORDER_NUMBER}}}</p>
        <p>Total: ${{{TOTAL}}}</p>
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
    fallback_value = "0"
  }
}
```

**Note**: Resend uses triple curly braces `{{{VARIABLE_NAME}}}` for template variables in HTML/text content, not double curly braces.

#### Argument Reference

- `name` (Required) - The name of the template
- `html` (Optional) - The HTML content of the email template
- `text` (Optional) - The plain text content of the email template
- `subject` (Optional) - The subject line of the email template
- `variables` (Optional) - List of variables used in the template
  - `key` (Required) - The variable key
  - `type` (Required) - The variable type (e.g., "string", "number")
  - `fallback_value` (Optional) - The fallback value for the variable

#### Attributes Reference

- `template_id` - The ID of the template
- `created_at` - The creation timestamp of the template

## Examples

See the [examples](./examples/) directory for more usage examples.

## Development

### Building the Provider

```bash
go build -o terraform-provider-resend
```

### Running Tests

```bash
go test ./...
```

### Generating Documentation

```bash
go generate ./...
```

## License

This project is licensed under the MIT License.

## Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

# terraform-provider-resend
