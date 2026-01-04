.PHONY: build install test clean fmt vet

build:
	go build -o terraform-provider-resend

install: build
	mkdir -p ~/.terraform.d/plugins/registry.terraform.io/grantfong/resend/1.0.0/$$(go env GOOS)_$$(go env GOARCH)
	cp terraform-provider-resend ~/.terraform.d/plugins/registry.terraform.io/grantfong/resend/1.0.0/$$(go env GOOS)_$$(go env GOARCH)/

test:
	go test ./...

fmt:
	go fmt ./...

vet:
	go vet ./...

clean:
	rm -f terraform-provider-resend
	rm -rf .terraform
	rm -f *.tfstate
	rm -f *.tfstate.backup

