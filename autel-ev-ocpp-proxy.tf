# Public OCPP proxy implementation. Repository settings and protection are owned
# here; the sanitized source, container image and deployment guides belong to the
# project itself. Household endpoints, pretrade identifiers and credentials stay
# outside this repository.
resource "github_workflow_repository_permissions" "autel_ev_ocpp_proxy" {
  repository                       = github_repository.repositories["autel-ev-ocpp-proxy"].name
  default_workflow_permissions     = "read"
  can_approve_pull_request_reviews = true
}

# Review and history protection apply from the first pull request. The project's
# own CI check is added to this ruleset only after its workflow publishes it, so
# no merge is blocked by a required check that the repository cannot produce.
resource "github_repository_ruleset" "autel_ev_ocpp_proxy" {
  name        = "Protect main"
  repository  = github_repository.repositories["autel-ev-ocpp-proxy"].name
  target      = "branch"
  enforcement = "active"

  # Organization owners may bypass this branch rule for maintenance.
  bypass_actors {
    actor_id    = local.owner_emergency_merge_actor.actor_id
    actor_type  = local.owner_emergency_merge_actor.actor_type
    bypass_mode = local.owner_emergency_merge_actor.bypass_mode
  }

  conditions {
    ref_name {
      include = ["~DEFAULT_BRANCH"]
      exclude = []
    }
  }

  rules {
    deletion         = true
    non_fast_forward = true
    pull_request {
      allowed_merge_methods             = ["squash"]
      required_approving_review_count   = 1
      dismiss_stale_reviews_on_push     = true
      require_last_push_approval        = true
      required_review_thread_resolution = true
    }
  }

  depends_on = [github_branch_default.main]
}

# A deployed proxy version must not silently move to different source bytes.
resource "github_repository_ruleset" "autel_ev_ocpp_proxy_tags" {
  name        = "Release standard - immutable version tags"
  repository  = github_repository.repositories["autel-ev-ocpp-proxy"].name
  target      = "tag"
  enforcement = "active"

  conditions {
    ref_name {
      include = ["refs/tags/v*"]
      exclude = []
    }
  }

  rules {
    deletion         = true
    update           = true
    non_fast_forward = true
  }
}
