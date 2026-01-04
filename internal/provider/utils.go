package provider

import (
	"os"
	"path/filepath"
	"strings"
)

// readFileContent reads content from a file path or returns the string as-is if it's not a valid file path.
// This function attempts to detect file paths. For better reliability, use Terraform's file() function instead.
func readFileContent(content string) (string, error) {
	// Skip if content is empty
	if content == "" {
		return content, nil
	}
	
	// Check if the content looks like a file path
	// Only treat as file path if:
	// 1. It's an absolute path (starts with /)
	// 2. It's a relative path (starts with ./ or ../)
	// 3. It starts with ~ (home directory)
	// 4. It's a short string (likely a path, not HTML content)
	// 5. It doesn't contain HTML-like tags (to avoid false positives)
	
	isLikelyFilePath := false
	contentTrimmed := strings.TrimSpace(content)
	
	// Check for absolute paths or relative paths
	if filepath.IsAbs(contentTrimmed) ||
		strings.HasPrefix(contentTrimmed, "./") ||
		strings.HasPrefix(contentTrimmed, "../") ||
		strings.HasPrefix(contentTrimmed, "~") {
		isLikelyFilePath = true
	}
	
	// Additional check: if it's a short string without HTML tags, might be a file path
	if !isLikelyFilePath && len(contentTrimmed) < 500 && !strings.Contains(contentTrimmed, "<") {
		// Check if it looks like a file path (has extension and no spaces or HTML)
		ext := filepath.Ext(contentTrimmed)
		if ext != "" && !strings.Contains(contentTrimmed, " ") {
			isLikelyFilePath = true
		}
	}
	
	if isLikelyFilePath {
		// Expand home directory
		if strings.HasPrefix(contentTrimmed, "~") {
			home, err := os.UserHomeDir()
			if err != nil {
				return "", err
			}
			contentTrimmed = filepath.Join(home, strings.TrimPrefix(contentTrimmed, "~"))
		}
		
		// Try to read file content
		data, err := os.ReadFile(contentTrimmed)
		if err != nil {
			// If file doesn't exist, return original content (might be a string that looks like a path)
			return content, nil
		}
		return string(data), nil
	}
	
	// Return as-is if it's not a file path (likely HTML/text content)
	return content, nil
}

