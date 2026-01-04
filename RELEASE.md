# Release Process

This document describes the process for releasing a new version of the Terraform Provider for Resend to the Terraform Registry.

## Prerequisites

1. **GPG Key Setup**: You need a GPG key for signing releases
   - Generate a GPG key: `gpg --gen-key`
     - Follow the prompts to create your key (name, email, passphrase)
   - **Find your key-id**: 
     ```bash
     gpg --list-secret-keys --keyid-format LONG
     ```
     - This will output something like:
       ```
       /Users/yourname/.gnupg/pubring.kbx
       ------------------------------------
       sec   rsa4096/ABCD1234EFGH5678 2024-01-01 [SC]
               1234567890ABCDEF1234567890ABCDEF12345678
       uid                 [ultimate] Your Name <[email protected]>
       ssb   rsa4096/XYZ9876WUVT5432 2024-01-01 [E]
       ```
     - The **key-id** is the part after the `/` in the `sec` line: `ABCD1234EFGH5678`
     - You can use the **long format** (16 characters): `ABCD1234EFGH5678`
     - Or the **short format** (last 8 characters): `EFGH5678`
     - For GitHub Secrets, use the **long format** (16 characters)
   - Export public key: `gpg --armor --export <key-id>`
     - Example: `gpg --armor --export ABCD1234EFGH5678`
   - Add the public key to your GitHub account: Settings → SSH and GPG keys → New GPG key
   - Export private key: `gpg --armor --export-secret-keys <key-id>`
     - Example: `gpg --armor --export-secret-keys ABCD1234EFGH5678`
     - **Important**: Keep this private key secure! This is what you'll add to GitHub Secrets

2. **GitHub Secrets**: Add the following secrets to your GitHub repository:
   - `GPG_PRIVATE_KEY`: The armored GPG private key
   - `GPG_PASSPHRASE`: The passphrase for your GPG key (if set)
   - `GPG_KEY_ID`: The key ID (last 16 characters of the fingerprint)

3. **Terraform Registry Setup**:
   - Create an account on [Terraform Registry](https://registry.terraform.io)
   - Publish your provider following the [Terraform Registry documentation](https://www.terraform.io/docs/registry/providers/publishing.html)

## Release Steps

1. **Update Version**: Update the version in relevant files if needed
   - The version is automatically extracted from the git tag

2. **Create and Push Tag**:
   ```bash
   git tag -a v1.0.0 -m "Release v1.0.0"
   git push origin v1.0.0
   ```

3. **GitHub Actions**: The release workflow will automatically:
   - Build binaries for all supported platforms (linux, darwin, windows; amd64, arm64)
   - Generate SHA256SUMS file
   - Sign the SHA256SUMS file with GPG
   - Generate and commit documentation
   - Create a GitHub release with all binaries attached

4. **Terraform Registry**: After the GitHub release is created:
   - The Terraform Registry will automatically detect the new release
   - It will verify the GPG signature
   - The provider will be available on the registry within a few minutes

## Supported Platforms

The provider is built for the following platforms:
- Linux (amd64, arm64)
- macOS (amd64, arm64)
- Windows (amd64, arm64)

## Versioning

Follow [Semantic Versioning](https://semver.org/):
- **MAJOR**: Breaking changes
- **MINOR**: New features (backward compatible)
- **PATCH**: Bug fixes (backward compatible)

Example tags: `v1.0.0`, `v1.1.0`, `v1.1.1`, `v2.0.0`

## Manual Release (Alternative)

If you need to create a release manually:

1. Build binaries:
   ```bash
   make build
   ```

2. Create SHA256SUMS:
   ```bash
   cd dist
   sha256sum terraform-provider-resend_* > SHA256SUMS
   ```

3. Sign SHA256SUMS:
   ```bash
   gpg --detach-sign --armor SHA256SUMS
   ```

4. Create GitHub release and attach all files

