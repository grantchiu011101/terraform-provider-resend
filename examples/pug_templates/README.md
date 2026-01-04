# Pug Template Example

This example demonstrates how to use [Pug](https://pugjs.org/) templates with the Resend Terraform provider. Pug is a clean, whitespace-sensitive template language for writing HTML.

## Benefits of Pug

- **Cleaner Syntax**: Less verbose than HTML
- **Better Readability**: Indentation-based structure
- **Template Inheritance**: Support for layouts and includes
- **Built-in Features**: Conditionals, loops, and mixins
- **Faster Development**: Write less code

## Prerequisites

- Node.js and npm installed
- Pug CLI (installed automatically via Makefile)

## Setup

**Terraform will automatically compile Pug templates for you!** No manual compilation needed.

1. **Set your Resend API key**:
   ```bash
   export RESEND_API_KEY="re_xxxxxxxxxxxxx"
   ```

2. **Initialize Terraform**:
   ```bash
   terraform init
   ```

3. **Review the plan** (Terraform will compile Pug templates automatically):
   ```bash
   terraform plan
   ```

4. **Apply the configuration**:
   ```bash
   terraform apply
   ```

**Note:** Terraform uses a `null_resource` with `local-exec` to automatically compile Pug templates before creating the Resend template. The compilation happens automatically when:
- You run `terraform plan` or `terraform apply`
- Pug source files (`.pug`) are modified
- The compiled files don't exist

If you prefer manual compilation, you can still use `make compile-pug`.

## Workflow

### Automatic Compilation (Recommended)

Terraform automatically compiles Pug templates for you:

1. **Edit Pug templates** in `templates/*.pug`
2. **Run Terraform**: `terraform plan` or `terraform apply`
   - Terraform will automatically detect changes and recompile
   - No manual compilation needed!

### Manual Compilation (Optional)

If you prefer to compile manually or use watch mode:

1. **Compile to HTML**: `make compile-pug`
2. **Watch mode** (auto-compile on changes): `make watch-pug`
3. **Review changes**: Check `templates/compiled/` directory
4. **Apply Terraform**: `terraform apply`

**Note:** With automatic compilation, Terraform will recompile if it detects changes to the Pug source files, so manual compilation is optional.

## File Structure

```
examples/pug_templates/
├── main.tf
├── Makefile
├── templates/
│   ├── welcome.pug          # Pug source file
│   ├── subject.pug          # Pug source file
│   ├── welcome.txt          # Plain text template
│   └── compiled/            # Generated HTML files
│       ├── welcome.html
│       └── subject.html
└── README.md
```

## Pug Template Example

Here's a simple Pug template:

```pug
doctype html
html
  head
    meta(charset='utf-8')
    title Welcome
  body
    h1 Welcome to {{{COMPANY_NAME}}}!
    p Hi {{{USER_NAME}}},
    p Thank you for joining us!
```

Compiles to:

```html
<!DOCTYPE html>
<html>
  <head>
    <meta charset="utf-8">
    <title>Welcome</title>
  </head>
  <body>
    <h1>Welcome to {{{COMPANY_NAME}}}!</h1>
    <p>Hi {{{USER_NAME}}},</p>
    <p>Thank you for joining us!</p>
  </body>
</html>
```

## Using Resend Variables in Pug

Resend template variables work the same way in Pug templates. Use triple curly braces:

```pug
h1 Welcome {{{USER_NAME}}}!
p Your order total is ${{{TOTAL}}}.
```

## Advanced Pug Features

### Using Includes

Create reusable components:

```pug
// templates/components/header.pug
header
  h1 {{{COMPANY_NAME}}}

// templates/welcome.pug
include components/header
p Welcome message...
```

### Using Layouts

```pug
// templates/layouts/email.pug
doctype html
html
  head
    block head
  body
    block content

// templates/welcome.pug
extends layouts/email
block content
  h1 Welcome!
```

### Conditionals and Loops

```pug
if items.length > 0
  ul
    each item in items
      li= item.name
else
  p No items found
```

## CI/CD Integration

Add Pug compilation to your CI/CD pipeline:

```yaml
# .github/workflows/terraform.yml
- name: Compile Pug templates
  run: |
    npm install -g pug-cli
    cd examples/pug_templates
    make compile-pug

- name: Run Terraform
  run: terraform apply
```

## Makefile Commands

- `make compile-pug` - Compile all Pug templates to HTML
- `make watch-pug` - Watch for changes and auto-compile
- `make clean` - Remove compiled templates
- `make install-pug` - Install Pug CLI globally

## Tips

1. **Keep compiled files in `.gitignore`** if you compile in CI/CD
2. **Use `path.module`** in Terraform to reference compiled files
3. **Test compiled HTML** before applying Terraform changes
4. **Use Pug's pretty option** for readable compiled HTML during development

## Resources

- [Pug Documentation](https://pugjs.org/api/getting-started.html)
- [Pug Syntax Guide](https://pugjs.org/language/attributes.html)
- [Pug GitHub](https://github.com/pugjs/pug)

