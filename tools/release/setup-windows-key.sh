#!/usr/bin/env bash
# Run once from the repository owner's account. The signing key stays in the owner's GPG keyring.
set -euo pipefail

repo=merchbysroli-tech/SRoli-Download
command -v gh >/dev/null
command -v gpg >/dev/null
gh auth status --hostname github.com
configured=$(gh variable list --repo "$repo" --json name --jq '.[] | select(.name == "SROLI_RELEASE_PUBLIC_KEY") | .name')
if [[ -n "$configured" ]]; then
  echo "The release verification key already exists. Reuse the matching signing key." >&2
  exit 1
fi
# Check the owner's Actions access before generating a key.
gh secret list --repo "$repo" --json name >/dev/null

fingerprint=${1:-}
if [[ -z "$fingerprint" ]]; then
  fingerprint=$(gpg --batch --status-fd 1 --pinentry-mode loopback --passphrase '' \
    --quick-generate-key 'SRoli Download Windows Releases <sroli-download@users.noreply.github.com>' \
    ed25519 sign never | awk '$2 == "KEY_CREATED" { print $4 }')
fi
if [[ ! "$fingerprint" =~ ^[0-9A-F]{40}$ ]]; then
  echo "Expected a 40-character GPG fingerprint." >&2
  exit 1
fi
gpg --batch --list-secret-keys "$fingerprint" >/dev/null
printf 'SRoli update signing key fingerprint: %s\n' "$fingerprint"

gpg --batch --pinentry-mode loopback --passphrase '' --armor --export-secret-keys "$fingerprint" |
  gh secret set SROLI_RELEASE_PRIVATE_KEY --repo "$repo"
gpg --batch --armor --export "$fingerprint" |
  gh variable set SROLI_RELEASE_PUBLIC_KEY --repo "$repo"

echo "Release keys are configured. Keep the original key in your GPG keyring for future releases."
