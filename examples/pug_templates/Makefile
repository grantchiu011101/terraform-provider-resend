.PHONY: compile-pug clean

# Install Pug CLI if not already installed
install-pug:
	@which pug > /dev/null || npm install -g pug-cli

# Compile Pug templates to HTML
compile-pug: install-pug
	@echo "Compiling Pug templates..."
	@mkdir -p templates/compiled
	@pug templates/*.pug -o templates/compiled --pretty
	@echo "Pug templates compiled successfully!"

# Clean compiled templates
clean:
	@rm -rf templates/compiled

# Watch and auto-compile Pug templates
watch-pug: install-pug
	@pug templates/*.pug -o templates/compiled --pretty --watch

