# Basic Welcome Email Template

This example demonstrates how to create a simple welcome email template with Resend.

## Features

- Simple, clean design
- HTML and plain text versions
- Template variables for personalization
- Minimal configuration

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

## Template Variables

This template uses the following variables:

- `COMPANY_NAME` (string): The name of your company
- `USER_NAME` (string): The name of the user being welcomed

## Sending Welcome Emails

Once the template is created, you can use it to send welcome emails via the Resend API:

```javascript
await resend.emails.send({
  from: 'welcome@yourdomain.com',
  to: '[email protected]',
  template: {
    id: resend_template.welcome_email.template_id,
    variables: {
      COMPANY_NAME: 'My Awesome Company',
      USER_NAME: 'John Doe'
    }
  }
});
```

