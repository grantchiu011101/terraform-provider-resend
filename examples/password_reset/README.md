# Password Reset Email Template

This example demonstrates how to create a password reset email template with Resend.

## Features

- HTML and plain text versions
- Responsive design
- Multiple template variables
- Security best practices (expiry time, clear instructions)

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

- `USER_NAME` (string): The name of the user requesting the password reset
- `APP_NAME` (string): The name of your application
- `RESET_LINK` (string): The password reset URL
- `EXPIRY_MINUTES` (number): Number of minutes until the reset link expires

## Sending Emails with This Template

Once the template is created, you can use it to send password reset emails via the Resend API:

```javascript
await resend.emails.send({
  from: 'noreply@yourdomain.com',
  to: '[email protected]',
  template: {
    id: resend_template.password_reset.template_id,
    variables: {
      USER_NAME: 'John Doe',
      APP_NAME: 'My App',
      RESET_LINK: 'https://yourapp.com/reset?token=abc123',
      EXPIRY_MINUTES: 30
    }
  }
});
```

