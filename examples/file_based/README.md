# File-Based Template Example

This example demonstrates how to manage email templates using external HTML and text files instead of embedding content directly in Terraform configuration.

## Benefits

- **Better Editor Support**: Get syntax highlighting, formatting, and validation for HTML
- **Separation of Concerns**: Keep template content separate from infrastructure code
- **Easier Collaboration**: Designers can work on HTML files without touching Terraform
- **Version Control**: Better diff tracking for template changes
- **Reusability**: Share templates across multiple resources

## Usage

1. Set your Resend API key:
   ```bash
   export RESEND_API_KEY="re_xxxxxxxxxxxxx"
   ```

2. Initialize Terraform:
   ```bash
   terraform init
   ```

3. Review the plan:
   ```bash
   terraform plan
   ```

4. Apply the configuration:
   ```bash
   terraform apply
   ```

## File Structure

```
examples/file_based/
├── main.tf
├── templates/
│   ├── welcome.html
│   ├── welcome.txt
│   └── subject.txt
└── README.md
```

## Using Terraform's `file()` Function

The `file()` function is the recommended way to load file contents:

```hcl
resource "resend_template" "example" {
  name    = "example"
  subject = file("${path.module}/templates/subject.txt")
  html    = file("${path.module}/templates/template.html")
  text    = file("${path.module}/templates/template.txt")
}
```

**Benefits of `file()` function:**
- Works with relative paths using `path.module`
- Better error messages if files are missing
- Evaluated at plan time, so you see issues early
- Works with Terraform's module system

## Alternative: Direct File Paths

You can also use direct file paths (though `file()` is recommended):

```hcl
resource "resend_template" "example" {
  name    = "example"
  html    = "./templates/template.html"  # Relative path
  # or
  html    = "/absolute/path/to/template.html"  # Absolute path
}
```

## Template Variables

Template files support Resend's variable syntax using triple curly braces:

```html
<h1>Welcome {{{USER_NAME}}}!</h1>
<p>Your order total is ${{{TOTAL}}}.</p>
```

Remember to define variables in your Terraform configuration:

```hcl
variables {
  key          = "USER_NAME"
  type         = "string"
  fallback_value = "Guest"
}
```

