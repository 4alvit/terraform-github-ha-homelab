mock_provider "github" {
  override_during = plan
  mock_data "github_repository" {
    defaults = {
      visibility = "public"
      archived   = false
    }
  }
}

run "autel_ev_ocpp_proxy_is_public_and_reviewed" {
  command = plan

  assert {
    condition = (
      github_repository.repositories["autel-ev-ocpp-proxy"].visibility == "public" &&
      github_repository.repositories["autel-ev-ocpp-proxy"].delete_branch_on_merge &&
      github_repository.repositories["autel-ev-ocpp-proxy"].allow_auto_merge &&
      one(one(github_repository.repositories["autel-ev-ocpp-proxy"].security_and_analysis).secret_scanning).status == "enabled" &&
      one(one(github_repository.repositories["autel-ev-ocpp-proxy"].security_and_analysis).secret_scanning_push_protection).status == "enabled" &&
      github_workflow_repository_permissions.autel_ev_ocpp_proxy.default_workflow_permissions == "read"
    )
    error_message = "The proxy repository must be public, squash-only with branch cleanup, and protected by secret scanning and read-only workflow tokens."
  }

  assert {
    condition = (
      github_repository_ruleset.autel_ev_ocpp_proxy.enforcement == "active" &&
      one(one(github_repository_ruleset.autel_ev_ocpp_proxy.rules).pull_request).required_approving_review_count == 1 &&
      one(one(github_repository_ruleset.autel_ev_ocpp_proxy.rules).pull_request).require_last_push_approval &&
      one(one(github_repository_ruleset.autel_ev_ocpp_proxy.rules).pull_request).required_review_thread_resolution &&
      one(github_repository_ruleset.autel_ev_ocpp_proxy.rules).deletion &&
      one(github_repository_ruleset.autel_ev_ocpp_proxy.rules).non_fast_forward &&
      one(one(github_repository_ruleset.autel_ev_ocpp_proxy.rules).required_status_checks).strict_required_status_checks_policy &&
      [
        for check in one(github_repository_ruleset.autel_ev_ocpp_proxy.rules).required_status_checks[0].required_check :
        check.context if check.context == "CI gate" && check.integration_id == 15368
      ] == ["CI gate"] &&
      length([
        for actor in github_repository_ruleset.autel_ev_ocpp_proxy.bypass_actors :
        actor if actor.actor_type == local.owner_emergency_merge_actor.actor_type
      ]) == 1 &&
      one(github_repository_ruleset.autel_ev_ocpp_proxy_tags.rules).update &&
      one(github_repository_ruleset.autel_ev_ocpp_proxy_tags.rules).deletion
    )
    error_message = "The default branch requires a current independent review, the GitHub Actions CI gate, history protection and immutable version tags, with only the documented owner bypass."
  }
}
