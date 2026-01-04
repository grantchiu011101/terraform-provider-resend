# File Import Examples

This example demonstrates how to import HTML files, TXT files, and Pug templates into your Terraform Resend templates.

## Overview

This example shows four different approaches:

1. **HTML File Import** - Using external HTML and TXT files
2. **TXT File Import** - Using TXT files for subject lines and content
3. **Pug File Import** - Using Pug templates (requires compilation)
4. **Mixed Approach** - Combining inline and file-based content

## Prerequisites

- Terraform >= 1.0
- Resend API key
- Node.js and npm (for Pug compilation, optional)

## Quick Start

### 1. HTML and TXT File Import

No additional setup needed! Just use Terraform's `file()` function:

```hcl
resource "resend_template" "example" {
  name    = "example"
  subject = file("${path.module}/templates/subject.txt")
  html    = file("${path.module}/templates/welcome.html")
  text    = file("${path.module}/templates/welcome.txt")
}
```

### 2. Pug File Import

1. **Compile Pug templates first**:
   ```bash
   make compile-pug
   ```

2. **Then use in Terraform**:
   ```hcl
   resource "resend_template" "example" {
     name    = "example"
     subject = file("${path.module}/templates/compiled/subject.html")
     html    = file("${path.module}/templates/compiled/welcome.html")
   }
   ```

## File Structure

```
examples/file_imports/
├── main.tf                    # Terraform configuration
├── Makefile                   # Pug compilation automation
├── README.md                  # This file
├── templates/
│   ├── welcome.html          # HTML template file
│   ├── welcome.txt           # Plain text template file
│   ├── subject.txt           # Subject line file
│   ├── email.html            # Another HTML template
│   ├── email.txt             # Another text template
│   ├── welcome.pug           # Pug source template
│   ├── subject.pug           # Pug source for subject
│   └── compiled/            # Generated HTML from Pug (after compilation)
│       ├── welcome.html
│       └── subject.html
└── .gitignore
```

## Examples

### Example 1: HTML File Import

```hcl
resource "resend_template" "html_file_example" {
  name    = "html-file-example"
  subject = "Welcome from HTML file"
  
  # Import HTML from external file
  html = file("${path.module}/templates/welcome.html")
  
  # Import text from external file
  text = file("${path.module}/templates/welcome.txt")
}
```

**Benefits:**
- ✅ Full HTML editor support (syntax highlighting, formatting)
- ✅ Easy to maintain and update
- ✅ Better version control (cleaner diffs)
- ✅ Can be edited by designers without touching Terraform

### Example 2: TXT File Import

```hcl
resource "resend_template" "txt_file_example" {
  name = "txt-file-example"
  
  # Import subject from TXT file
  subject = file("${path.module}/templates/subject.txt")
  
  html = file("${path.module}/templates/email.html")
  text = file("${path.module}/templates/email.txt")
}
```

**Use Cases:**
- Subject lines stored in separate files
- Plain text email versions
- Configuration files for email content

### Example 3: Pug File Import

**Step 1: Write Pug template** (`templates/welcome.pug`):
```pug
doctype html
html(lang='en')
  head
    title Welcome
  body
    h1 Welcome to {{{COMPANY_NAME}}}!
    p Hi {{{USER_NAME}}},
```

**Step 2: Compile to HTML**:
```bash
make compile-pug
```

**Step 3: Use in Terraform**:
```hcl
resource "resend_template" "pug_file_example" {
  name = "pug-file-example"
  
  subject = file("${path.module}/templates/compiled/subject.html")
  html    = file("${path.module}/templates/compiled/welcome.html")
}
```

**Benefits:**
- ✅ Cleaner, more readable syntax
- ✅ Less verbose than HTML
- ✅ Template inheritance and includes
- ✅ Built-in features (conditionals, loops, mixins)

### Example 4: Mixed Approach

```hcl
resource "resend_template" "mixed_example" {
  name = "mixed-example"
  
  # Subject from file
  subject = file("${path.module}/templates/subject.txt")
  
  # HTML from file
  html = file("${path.module}/templates/welcome.html")
  
  # Text inline
  text = <<-EOT
    Welcome to {{{COMPANY_NAME}}}!
    Hi {{{USER_NAME}}},
  EOT
}
```

**Use Cases:**
- When some content is static (files) and some is dynamic (inline)
- Gradual migration from inline to file-based
- Quick prototypes with some file-based content

## Usage Instructions

### For HTML/TXT Files

1. **Set your Resend API key**:
   ```bash
   export RESEND_API_KEY="re_xxxxxxxxxxxxx"
   ```

2. **Initialize Terraform**:
   ```bash
   terraform init
   ```

3. **Review the plan**:
   ```bash
   terraform plan
   ```

4. **Apply the configuration**:
   ```bash
   terraform apply
   ```

### For Pug Files

**Terraform will automatically compile Pug templates for you!**

1. **Set your Resend API key**:
   ```bash
   export RESEND_API_KEY="re_xxxxxxxxxxxxx"
   ```

2. **Initialize and apply** (compilation happens automatically):
   ```bash
   terraform init
   terraform plan    # Pug templates will be compiled automatically
   terraform apply   # Pug templates will be compiled automatically
   ```

**Note:** The `null_resource.compile_pug_templates` resource automatically compiles Pug files before the template is created. If you prefer manual compilation, you can still use `make compile-pug`.

## Makefile Commands

- `make compile-pug` - Compile all Pug templates to HTML
- `make watch-pug` - Watch for changes and auto-compile (development)
- `make clean` - Remove compiled templates
- `make install-pug` - Install Pug CLI globally
- `make help` - Show available commands

## Template Variables

All templates support Resend's variable syntax using triple curly braces:

```html
<h1>Welcome {{{USER_NAME}}}!</h1>
<p>Your order total is ${{{TOTAL}}}.</p>
```

Define variables in Terraform:

```hcl
variables {
  key          = "USER_NAME"
  type         = "string"
  fallback_value = "Guest"
}
```

## Best Practices

### 1. Use `path.module` for Relative Paths

```hcl
# ✅ Good - works with modules
html = file("${path.module}/templates/welcome.html")

# ❌ Avoid - breaks with modules
html = file("./templates/welcome.html")
```

### 2. Organize Templates in Subdirectories

```
templates/
├── emails/
│   ├── welcome.html
│   └── order.html
├── subjects/
│   └── welcome.txt
└── pug/
    └── welcome.pug
```

### 3. Version Control Compiled Files

**Option A: Include compiled files** (for simplicity):
```gitignore
# Don't ignore compiled files
```

**Option B: Exclude compiled files** (recommended for Pug):
```gitignore
# .gitignore
templates/compiled/
```

Then compile in CI/CD:
```yaml
- name: Compile Pug templates
  run: make compile-pug
```

### 4. Use Consistent Naming

```
welcome.html    → HTML version
welcome.txt     → Text version
welcome.pug     → Pug source
subject.txt     → Subject line
```

## Troubleshooting

### File Not Found Error

```
Error: open templates/welcome.html: no such file or directory
```

**Solution:** Use `path.module` for relative paths:
```hcl
html = file("${path.module}/templates/welcome.html")
```

### Pug Compilation Fails

```
Error: pug: command not found
```

**Solution:** Install Pug CLI:
```bash
make install-pug
# or
npm install -g pug-cli
```

### Template Variables Not Working

Make sure you're using triple curly braces:
```html
<!-- ✅ Correct -->
<h1>{{{USER_NAME}}}</h1>

<!-- ❌ Wrong -->
<h1>{{USER_NAME}}</h1>
```

## CI/CD Integration

### GitHub Actions Example

```yaml
name: Deploy Templates

on:
  push:
    branches: [main]

jobs:
  deploy:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3
      
      - name: Setup Node.js
        uses: actions/setup-node@v3
        with:
          node-version: '18'
      
      - name: Compile Pug templates
        run: |
          npm install -g pug-cli
          cd examples/file_imports
          make compile-pug
      
      - name: Terraform Apply
        run: |
          cd examples/file_imports
          terraform init
          terraform apply -auto-approve
        env:
          RESEND_API_KEY: ${{ secrets.RESEND_API_KEY }}
```

## Resources

- [Terraform file() Function](https://www.terraform.io/docs/language/functions/file.html)
- [Pug Documentation](https://pugjs.org/api/getting-started.html)
- [Resend Template Variables](https://resend.com/docs/dashboard/templates/introduction)

