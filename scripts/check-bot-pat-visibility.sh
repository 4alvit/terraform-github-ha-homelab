#!/usr/bin/env bash
# Verify the review-bot credential's access model before planning changes to
# github_actions_organization_secret_repository resources.
#
# Those resources can only exist while the organization secret uses
# `selected` visibility. While it is visible to `all` repositories GitHub
# reports no memberships and rejects new ones with HTTP 409, so every plan
# would propose creates that cannot be applied. This check reads metadata
# only: it never retrieves the secret value.
#
# Requires a credential with admin:org scope (organization secret metadata).
set -euo pipefail

ORG="${BOT_PAT_ORG:-ha-homelab}"
SECRET="${BOT_PAT_SECRET:-BOT_PAT}"

if ! command -v gh >/dev/null 2>&1; then
  echo "gh is required to read organization secret metadata" >&2
  exit 2
fi

metadata="$(gh api "/orgs/${ORG}/actions/secrets" --jq ".secrets[] | select(.name == \"${SECRET}\") | [.visibility, .created_at, .updated_at] | @tsv")"
if [ -z "$metadata" ]; then
  echo "${SECRET}: not found in ${ORG}; the association resources cannot be planned" >&2
  exit 1
fi

visibility="$(printf '%s' "$metadata" | cut -f1)"
created="$(printf '%s' "$metadata" | cut -f2)"
updated="$(printf '%s' "$metadata" | cut -f3)"

case "$visibility" in
  selected)
    members="$(gh api "/orgs/${ORG}/actions/secrets/${SECRET}/repositories" --jq '.total_count')"
    echo "${SECRET}: visibility=selected, ${members} repositories, created ${created}, updated ${updated}"
    exit 0
    ;;
  all)
    echo "${SECRET}: visibility=all, created ${created}, updated ${updated}" >&2
    echo "  Every repository can read the credential, so no per-repository membership" >&2
    echo "  exists and GitHub rejects adding one (HTTP 409). Restore selected" >&2
    echo "  visibility with the reviewed repository list before applying" >&2
    echo "  membership changes. See docs/review-bot-access.md." >&2
    exit 1
    ;;
  *)
    echo "${SECRET}: unexpected visibility '${visibility}'" >&2
    exit 1
    ;;
esac
