package provider

import (
	"context"
	"fmt"

	"github.com/hashicorp/terraform-plugin-sdk/v2/diag"
	"github.com/hashicorp/terraform-plugin-sdk/v2/helper/schema"
	"github.com/resend/resend-go/v2"
)

func New() *schema.Provider {
	return &schema.Provider{
		Schema: map[string]*schema.Schema{
			"api_key": {
				Type:        schema.TypeString,
				Required:    true,
				DefaultFunc: schema.EnvDefaultFunc("RESEND_API_KEY", nil),
				Description: "The Resend API key. Can also be set via RESEND_API_KEY environment variable.",
				Sensitive:   true,
			},
		},
		ResourcesMap: map[string]*schema.Resource{
			"resend_template": resourceTemplate(),
		},
		DataSourcesMap: map[string]*schema.Resource{},
		ConfigureContextFunc: configureProvider,
	}
}

func configureProvider(ctx context.Context, d *schema.ResourceData) (interface{}, diag.Diagnostics) {
	apiKey := d.Get("api_key").(string)

	if apiKey == "" {
		return nil, diag.FromErr(fmt.Errorf("api_key is required"))
	}

	client := resend.NewClient(apiKey)

	return client, nil
}

