package provider

import (
	"context"
	"fmt"

	"github.com/hashicorp/terraform-plugin-sdk/v2/diag"
	"github.com/hashicorp/terraform-plugin-sdk/v2/helper/schema"
	"github.com/resend/resend-go/v2"
)

func resourceTemplate() *schema.Resource {
	return &schema.Resource{
		CreateContext: resourceTemplateCreate,
		ReadContext:   resourceTemplateRead,
		UpdateContext: resourceTemplateUpdate,
		DeleteContext: resourceTemplateDelete,
		Importer: &schema.ResourceImporter{
			StateContext: schema.ImportStatePassthroughContext,
		},
		Schema: map[string]*schema.Schema{
			"name": {
				Type:        schema.TypeString,
				Required:    true,
				Description: "The name of the template.",
			},
			"html": {
				Type:        schema.TypeString,
				Optional:    true,
				Description: "The HTML content of the email template. Can be inline HTML or a file path (relative or absolute). Use Terraform's `file()` function for better file handling.",
			},
			"text": {
				Type:        schema.TypeString,
				Optional:    true,
				Description: "The plain text content of the email template. Can be inline text or a file path (relative or absolute). Use Terraform's `file()` function for better file handling.",
			},
			"subject": {
				Type:        schema.TypeString,
				Optional:    true,
				Description: "The subject line of the email template. Can be inline text or a file path (relative or absolute).",
			},
			"variables": {
				Type:        schema.TypeList,
				Optional:    true,
				Description: "Variables used in the template.",
				Elem: &schema.Resource{
					Schema: map[string]*schema.Schema{
						"key": {
							Type:        schema.TypeString,
							Required:    true,
							Description: "The variable key.",
						},
						"type": {
							Type:        schema.TypeString,
							Required:    true,
							Description: "The variable type (e.g., 'string', 'number').",
						},
						"fallback_value": {
							Type:        schema.TypeString,
							Optional:    true,
							Description: "The fallback value for the variable.",
						},
					},
				},
			},
			"template_id": {
				Type:        schema.TypeString,
				Computed:    true,
				Description: "The ID of the template.",
			},
			"created_at": {
				Type:        schema.TypeString,
				Computed:    true,
				Description: "The creation timestamp of the template.",
			},
		},
	}
}

func resourceTemplateCreate(ctx context.Context, d *schema.ResourceData, m interface{}) diag.Diagnostics {
	client := m.(*resend.Client)

	name := d.Get("name").(string)
	htmlRaw := d.Get("html").(string)
	textRaw := d.Get("text").(string)
	subjectRaw := d.Get("subject").(string)

	params := resend.CreateTemplateRequest{
		Name: name,
	}

	// Handle HTML - support both inline content and file paths
	if htmlRaw != "" {
		html, err := readFileContent(htmlRaw)
		if err != nil {
			return diag.FromErr(fmt.Errorf("error reading HTML file: %w", err))
		}
		params.HTML = &html
	}
	
	// Handle text - support both inline content and file paths
	if textRaw != "" {
		text, err := readFileContent(textRaw)
		if err != nil {
			return diag.FromErr(fmt.Errorf("error reading text file: %w", err))
		}
		params.Text = &text
	}
	
	// Handle subject - support both inline content and file paths
	if subjectRaw != "" {
		subject, err := readFileContent(subjectRaw)
		if err != nil {
			return diag.FromErr(fmt.Errorf("error reading subject file: %w", err))
		}
		params.Subject = &subject
	}

	// Handle variables
	if v, ok := d.GetOk("variables"); ok {
		variables := make([]resend.TemplateVariable, 0)
		for _, varMap := range v.([]interface{}) {
			varData := varMap.(map[string]interface{})
			variable := resend.TemplateVariable{
				Key: varData["key"].(string),
				Type: varData["type"].(string),
			}
			if fallback, ok := varData["fallback_value"].(string); ok && fallback != "" {
				variable.FallbackValue = &fallback
			}
			variables = append(variables, variable)
		}
		params.Variables = variables
	}

	template, err := client.Templates.Create(ctx, params)
	if err != nil {
		return diag.FromErr(fmt.Errorf("error creating template: %w", err))
	}

	d.SetId(template.Id)
	return resourceTemplateRead(ctx, d, m)
}

func resourceTemplateRead(ctx context.Context, d *schema.ResourceData, m interface{}) diag.Diagnostics {
	client := m.(*resend.Client)

	templateID := d.Id()

	template, err := client.Templates.Get(ctx, templateID)
	if err != nil {
		return diag.FromErr(fmt.Errorf("error reading template: %w", err))
	}

	if err := d.Set("name", template.Name); err != nil {
		return diag.FromErr(err)
	}
	if err := d.Set("html", template.HTML); err != nil {
		return diag.FromErr(err)
	}
	if err := d.Set("text", template.Text); err != nil {
		return diag.FromErr(err)
	}
	if err := d.Set("subject", template.Subject); err != nil {
		return diag.FromErr(err)
	}
	if err := d.Set("template_id", template.Id); err != nil {
		return diag.FromErr(err)
	}
	if err := d.Set("created_at", template.CreatedAt); err != nil {
		return diag.FromErr(err)
	}

	// Set variables
	if template.Variables != nil {
		variables := make([]map[string]interface{}, 0)
		for _, v := range template.Variables {
			varMap := map[string]interface{}{
				"key":  v.Key,
				"type": v.Type,
			}
			if v.FallbackValue != nil {
				varMap["fallback_value"] = *v.FallbackValue
			}
			variables = append(variables, varMap)
		}
		if err := d.Set("variables", variables); err != nil {
			return diag.FromErr(err)
		}
	}

	return nil
}

func resourceTemplateUpdate(ctx context.Context, d *schema.ResourceData, m interface{}) diag.Diagnostics {
	client := m.(*resend.Client)

	templateID := d.Id()
	name := d.Get("name").(string)
	htmlRaw := d.Get("html").(string)
	textRaw := d.Get("text").(string)
	subjectRaw := d.Get("subject").(string)

	params := resend.UpdateTemplateRequest{
		Name: name,
	}

	// Handle HTML - support both inline content and file paths
	if htmlRaw != "" {
		html, err := readFileContent(htmlRaw)
		if err != nil {
			return diag.FromErr(fmt.Errorf("error reading HTML file: %w", err))
		}
		params.HTML = &html
	}
	
	// Handle text - support both inline content and file paths
	if textRaw != "" {
		text, err := readFileContent(textRaw)
		if err != nil {
			return diag.FromErr(fmt.Errorf("error reading text file: %w", err))
		}
		params.Text = &text
	}
	
	// Handle subject - support both inline content and file paths
	if subjectRaw != "" {
		subject, err := readFileContent(subjectRaw)
		if err != nil {
			return diag.FromErr(fmt.Errorf("error reading subject file: %w", err))
		}
		params.Subject = &subject
	}

	// Handle variables
	if v, ok := d.GetOk("variables"); ok {
		variables := make([]resend.TemplateVariable, 0)
		for _, varMap := range v.([]interface{}) {
			varData := varMap.(map[string]interface{})
			variable := resend.TemplateVariable{
				Key: varData["key"].(string),
				Type: varData["type"].(string),
			}
			if fallback, ok := varData["fallback_value"].(string); ok && fallback != "" {
				variable.FallbackValue = &fallback
			}
			variables = append(variables, variable)
		}
		params.Variables = variables
	}

	_, err := client.Templates.Update(ctx, templateID, params)
	if err != nil {
		return diag.FromErr(fmt.Errorf("error updating template: %w", err))
	}

	return resourceTemplateRead(ctx, d, m)
}

func resourceTemplateDelete(ctx context.Context, d *schema.ResourceData, m interface{}) diag.Diagnostics {
	client := m.(*resend.Client)

	templateID := d.Id()

	err := client.Templates.Remove(ctx, templateID)
	if err != nil {
		return diag.FromErr(fmt.Errorf("error deleting template: %w", err))
	}

	d.SetId("")
	return nil
}

