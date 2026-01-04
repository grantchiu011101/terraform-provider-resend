# Order Confirmation Email Template

This example demonstrates how to create an e-commerce order confirmation email template with Resend.

## Features

- Professional e-commerce design
- Order details display
- HTML and plain text versions
- Responsive layout
- Multiple template variables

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

- `ORDER_NUMBER` (string): The order number/ID
- `TOTAL` (number): The total order amount
- `ITEM_COUNT` (number): The number of items in the order

## Sending Order Confirmations

Once the template is created, you can use it to send order confirmation emails via the Resend API:

```javascript
await resend.emails.send({
  from: 'orders@yourdomain.com',
  to: '[email protected]',
  template: {
    id: resend_template.order_confirmation.template_id,
    variables: {
      ORDER_NUMBER: 'ORD-12345',
      TOTAL: 99.99,
      ITEM_COUNT: 3
    }
  }
});
```

## Customization

You can extend this template to include:
- Order item details
- Shipping information
- Tracking numbers
- Estimated delivery dates
- Return policy information

