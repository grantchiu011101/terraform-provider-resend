.PHONY: compile-pug clean install-pug watch-pug

# Install Pug CLI if not already installed
install-pug:
	@echo "Installing Pug CLI..."
	@which pug > /dev/null || npm install -g pug-cli
	@echo "Pug CLI installed successfully!"

# Compile Pug templates to HTML
compile-pug: install-pug
	@echo "Compiling Pug templates..."
	@mkdir -p templates/compiled
	@pug templates/*.pug -o templates/compiled --pretty
	@echo "Pug templates compiled successfully!"
	@echo "Compiled files:"
	@ls -la templates/compiled/

# Watch and auto-compile Pug templates (for development)
watch-pug: install-pug
	@echo "Watching Pug templates for changes..."
	@mkdir -p templates/compiled
	@pug templates/*.pug -o templates/compiled --pretty --watch

# Clean compiled templates
clean:
	@echo "Cleaning compiled templates..."
	@rm -rf templates/compiled
	@echo "Clean complete!"

# Show help
help:
	@echo "Available commands:"
	@echo "  make compile-pug  - Compile all Pug templates to HTML"
	@echo "  make watch-pug    - Watch for changes and auto-compile"
	@echo "  make clean        - Remove compiled templates"
	@echo "  make install-pug  - Install Pug CLI globally"
	@echo "  make help         - Show this help message"

