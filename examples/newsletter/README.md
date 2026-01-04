# Newsletter Email Template

This example demonstrates how to create a comprehensive newsletter email template with Resend.

## Features

- Professional newsletter layout
- Featured article section
- Latest updates list
- Statistics dashboard
- Footer with unsubscribe links
- Responsive design
- HTML and plain text versions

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

### Header
- `NEWSLETTER_TITLE` (string): Title of the newsletter
- `DATE` (string): Publication date

### Featured Article
- `FEATURED_TITLE` (string): Title of the featured article
- `FEATURED_SUMMARY` (string): Summary/description of the featured article
- `FEATURED_LINK` (string): URL to the full article

### Updates
- `UPDATE_1_TITLE` (string): Title of first update
- `UPDATE_1_DESCRIPTION` (string): Description of first update
- `UPDATE_2_TITLE` (string): Title of second update
- `UPDATE_2_DESCRIPTION` (string): Description of second update
- `UPDATE_3_TITLE` (string): Title of third update
- `UPDATE_3_DESCRIPTION` (string): Description of third update

### Statistics
- `STAT_NEW_USERS` (number): Number of new users this week
- `STAT_TOTAL_USERS` (number): Total number of users
- `STAT_GROWTH_PERCENT` (number): Growth percentage

### Footer
- `COMPANY_NAME` (string): Name of your company
- `UNSUBSCRIBE_LINK` (string): URL for unsubscribe page
- `PREFERENCES_LINK` (string): URL for email preferences page
- `YEAR` (number): Current year

## Sending Newsletters

Once the template is created, you can use it to send newsletters via the Resend API:

```javascript
await resend.emails.send({
  from: 'newsletter@yourdomain.com',
  to: '[email protected]',
  template: {
    id: resend_template.newsletter.template_id,
    variables: {
      NEWSLETTER_TITLE: 'Monthly Newsletter',
      DATE: 'January 2024',
      FEATURED_TITLE: 'New Feature Launch',
      FEATURED_SUMMARY: 'We\'re excited to announce our latest feature...',
      FEATURED_LINK: 'https://yourapp.com/blog/new-feature',
      UPDATE_1_TITLE: 'Product Update',
      UPDATE_1_DESCRIPTION: 'We\'ve improved our dashboard...',
      UPDATE_2_TITLE: 'Community News',
      UPDATE_2_DESCRIPTION: 'Join our upcoming webinar...',
      UPDATE_3_TITLE: 'Security Update',
      UPDATE_3_DESCRIPTION: 'We\'ve enhanced our security...',
      STAT_NEW_USERS: 150,
      STAT_TOTAL_USERS: 5000,
      STAT_GROWTH_PERCENT: 3,
      COMPANY_NAME: 'My Company',
      UNSUBSCRIBE_LINK: 'https://yourapp.com/unsubscribe?token=abc123',
      PREFERENCES_LINK: 'https://yourapp.com/preferences?token=abc123',
      YEAR: 2024
    }
  }
});
```

