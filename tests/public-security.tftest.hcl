mock_provider "github" {
  override_during = plan
  mock_data "github_repository" {
    defaults = {
      visibility = "public"
      archived   = false
    }
  }
}

run "echo_dot_review_is_required_with_empty_optional_activation" {
  command = plan
  variables {
    public_security_enforcement_repositories = []
  }
  assert {
    condition = try(
      one(one(github_repository_ruleset.echo_dot.rules).pull_request).required_approving_review_count == 1 &&
      one(one(github_repository_ruleset.echo_dot.rules).pull_request).dismiss_stale_reviews_on_push &&
      one(one(github_repository_ruleset.echo_dot.rules).pull_request).require_last_push_approval &&
      one(one(github_repository_ruleset.echo_dot.rules).pull_request).required_review_thread_resolution &&
      length(github_repository_ruleset.echo_dot.bypass_actors) == 1 &&
      one(github_repository_ruleset.echo_dot.bypass_actors).actor_type == local.owner_emergency_merge_actor.actor_type &&
      one(github_repository_ruleset.echo_dot.bypass_actors).bypass_mode == "always" &&
      one(one(github_repository_ruleset.echo_dot.rules).required_status_checks).strict_required_status_checks_policy &&
      length(one(one(github_repository_ruleset.echo_dot.rules).required_status_checks).required_check) == 1 &&
      one(one(one(github_repository_ruleset.echo_dot.rules).required_status_checks).required_check).context == "CI gate" &&
      one(one(one(github_repository_ruleset.echo_dot.rules).required_status_checks).required_check).integration_id == 15368,
      false,
    )
    error_message = "An empty optional activation list must retain one current Echo Dot review, its exact CI gate, and only the owner bypass."
  }
}

run "echo_dot_review_activation_preserves_ci" {
  command = plan
  variables {
    public_security_enforcement_repositories = ["ha-echo-dot"]
  }
  assert {
    condition = try(
      one(one(github_repository_ruleset.echo_dot.rules).pull_request).required_approving_review_count == 1 &&
      (
        length([for actor in github_repository_ruleset.echo_dot.bypass_actors : actor if actor.actor_type == local.owner_emergency_merge_actor.actor_type]) == 1 &&
        alltrue([
          for actor in github_repository_ruleset.echo_dot.bypass_actors :
          coalesce(actor.actor_id, 0) == coalesce(local.owner_emergency_merge_actor.actor_id, 0) && actor.bypass_mode == "always"
          if actor.actor_type == local.owner_emergency_merge_actor.actor_type
        ]) &&
        length([for actor in github_repository_ruleset.echo_dot.bypass_actors : actor if actor.actor_type != local.owner_emergency_merge_actor.actor_type]) == 0
      ) &&
      one(one(github_repository_ruleset.echo_dot.rules).required_status_checks).strict_required_status_checks_policy &&
      length(one(one(github_repository_ruleset.echo_dot.rules).required_status_checks).required_check) == 1 &&
      one(one(one(github_repository_ruleset.echo_dot.rules).required_status_checks).required_check).context == "CI gate" &&
      one(one(one(github_repository_ruleset.echo_dot.rules).required_status_checks).required_check).integration_id == 15368,
      false,
    )
    error_message = "Activating Echo Dot's independent review must retain the strict app-bound CI gate."
  }
}

run "slzb_review_is_required_with_empty_optional_activation" {
  command = plan
  variables {
    public_security_enforcement_repositories = []
  }
  assert {
    condition = try(
      one(one(github_repository_ruleset.slzb_06_recovery.rules).pull_request).required_approving_review_count == 1 &&
      one(one(github_repository_ruleset.slzb_06_recovery.rules).pull_request).required_review_thread_resolution &&
      (
        length([for actor in github_repository_ruleset.slzb_06_recovery.bypass_actors : actor if actor.actor_type == local.owner_emergency_merge_actor.actor_type]) == 1 &&
        alltrue([
          for actor in github_repository_ruleset.slzb_06_recovery.bypass_actors :
          coalesce(actor.actor_id, 0) == coalesce(local.owner_emergency_merge_actor.actor_id, 0) && actor.bypass_mode == "always"
          if actor.actor_type == local.owner_emergency_merge_actor.actor_type
        ]) &&
        length([for actor in github_repository_ruleset.slzb_06_recovery.bypass_actors : actor if actor.actor_type != local.owner_emergency_merge_actor.actor_type]) == 0
      ) &&
      one(one(github_repository_ruleset.slzb_06_recovery.rules).required_status_checks).strict_required_status_checks_policy &&
      length(one(one(github_repository_ruleset.slzb_06_recovery.rules).required_status_checks).required_check) == 1 &&
      one(one(one(github_repository_ruleset.slzb_06_recovery.rules).required_status_checks).required_check).context == "CI gate" &&
      one(one(one(github_repository_ruleset.slzb_06_recovery.rules).required_status_checks).required_check).integration_id == 15368,
      false,
    )
    error_message = "SLZB must retain one current review and its exact app-bound CI gate with only the owner bypass, even when optional activation is empty."
  }
}

run "public_k3s_requires_review_and_exact_ci_with_owner_exception" {
  command = plan
  assert {
    condition = try(
      github_repository_ruleset.public_k3s.enforcement == "active" &&
      (
        length([for actor in github_repository_ruleset.public_k3s.bypass_actors : actor if actor.actor_type == local.owner_emergency_merge_actor.actor_type]) == 1 &&
        alltrue([
          for actor in github_repository_ruleset.public_k3s.bypass_actors :
          coalesce(actor.actor_id, 0) == coalesce(local.owner_emergency_merge_actor.actor_id, 0) && actor.bypass_mode == "always"
          if actor.actor_type == local.owner_emergency_merge_actor.actor_type
        ]) &&
        length([for actor in github_repository_ruleset.public_k3s.bypass_actors : actor if actor.actor_type != local.owner_emergency_merge_actor.actor_type]) == 0
      ) &&
      toset(one(one(github_repository_ruleset.public_k3s.conditions).ref_name).include) == toset(["~DEFAULT_BRANCH"]) &&
      one(github_repository_ruleset.public_k3s.rules).deletion &&
      one(github_repository_ruleset.public_k3s.rules).non_fast_forward &&
      one(one(github_repository_ruleset.public_k3s.rules).pull_request).required_approving_review_count == 1 &&
      one(one(github_repository_ruleset.public_k3s.rules).pull_request).dismiss_stale_reviews_on_push &&
      one(one(github_repository_ruleset.public_k3s.rules).pull_request).require_last_push_approval &&
      one(one(github_repository_ruleset.public_k3s.rules).pull_request).required_review_thread_resolution &&
      one(one(github_repository_ruleset.public_k3s.rules).required_status_checks).strict_required_status_checks_policy &&
      length(one(one(github_repository_ruleset.public_k3s.rules).required_status_checks).required_check) == 1 &&
      one(one(one(github_repository_ruleset.public_k3s.rules).required_status_checks).required_check).context == "CI gate" &&
      one(one(one(github_repository_ruleset.public_k3s.rules).required_status_checks).required_check).integration_id == 15368,
      false,
    )
    error_message = "Public k3s source must require one current review and its actual Actions CI gate while protecting branch history."
  }
}

run "home_studio_closed_jobs_require_main_and_review" {
  command = plan
  assert {
    condition = (
      github_repository_environment.home_studio_closed_build.environment == "closed-build" &&
      !github_repository_environment.home_studio_closed_build.can_admins_bypass &&
      one(github_repository_environment.home_studio_closed_build.reviewers).users == toset([272257197]) &&
      one(github_repository_environment.home_studio_closed_build.deployment_branch_policy).custom_branch_policies &&
      !one(github_repository_environment.home_studio_closed_build.deployment_branch_policy).protected_branches &&
      github_repository_environment_deployment_policy.home_studio_closed_main.branch_pattern == "main"
    )
    error_message = "Closed package credentials must be restricted to reviewed main-branch jobs without an administrator bypass."
  }
}

run "zac93_requires_source_and_secret_checks_with_owner_exception" {
  command = plan
  assert {
    condition = (
      github_repository.repositories["zac93-esp32"].visibility == "public" &&
      github_repository.repositories["zac93-esp32"].allow_auto_merge &&
      one(one(github_repository.repositories["zac93-esp32"].security_and_analysis).secret_scanning).status == "enabled" &&
      one(one(github_repository.repositories["zac93-esp32"].security_and_analysis).secret_scanning_push_protection).status == "enabled" &&
      github_repository_ruleset.zac93_publication.enforcement == "active" &&
      (
        length([for actor in github_repository_ruleset.zac93_publication.bypass_actors : actor if actor.actor_type == local.owner_emergency_merge_actor.actor_type]) == 1 &&
        alltrue([
          for actor in github_repository_ruleset.zac93_publication.bypass_actors :
          coalesce(actor.actor_id, 0) == coalesce(local.owner_emergency_merge_actor.actor_id, 0) && actor.bypass_mode == "always"
          if actor.actor_type == local.owner_emergency_merge_actor.actor_type
        ]) &&
        length([for actor in github_repository_ruleset.zac93_publication.bypass_actors : actor if actor.actor_type != local.owner_emergency_merge_actor.actor_type]) == 0
      ) &&
      one(github_repository_ruleset.zac93_publication.rules).deletion &&
      one(github_repository_ruleset.zac93_publication.rules).non_fast_forward &&
      one(one(github_repository_ruleset.zac93_publication.rules).pull_request).required_approving_review_count == 1 &&
      one(one(github_repository_ruleset.zac93_publication.rules).pull_request).dismiss_stale_reviews_on_push &&
      one(one(github_repository_ruleset.zac93_publication.rules).pull_request).require_last_push_approval &&
      one(one(github_repository_ruleset.zac93_publication.rules).pull_request).required_review_thread_resolution &&
      one(one(github_repository_ruleset.zac93_publication.rules).required_status_checks).strict_required_status_checks_policy &&
      toset([for check in one(one(github_repository_ruleset.zac93_publication.rules).required_status_checks).required_check : check.context]) == toset(["check", "secrets"]) &&
      alltrue([for check in one(one(github_repository_ruleset.zac93_publication.rules).required_status_checks).required_check : check.integration_id == 15368])
    )
    error_message = "The ZAC93 guide must require one current review and retain auto-merge, both app-bound publication checks, resolved threads, and only the owner bypass."
  }
}

run "new_echomuse_repository_requires_secrets_review_and_ci_protection" {
  command = plan
  assert {
    condition = (
      github_repository.repositories["ha-echomuse"].visibility == "public" &&
      github_repository.repositories["ha-echomuse"].has_issues &&
      one(one(github_repository.repositories["ha-echomuse"].security_and_analysis).secret_scanning).status == "enabled" &&
      one(one(github_repository.repositories["ha-echomuse"].security_and_analysis).secret_scanning_push_protection).status == "enabled" &&
      github_branch_default.main["ha-echomuse"].branch == "main" &&
      github_repository_ruleset.echomuse.enforcement == "active" &&
      (
        length([for actor in github_repository_ruleset.echomuse.bypass_actors : actor if actor.actor_type == local.owner_emergency_merge_actor.actor_type]) == 1 &&
        alltrue([
          for actor in github_repository_ruleset.echomuse.bypass_actors :
          coalesce(actor.actor_id, 0) == coalesce(local.owner_emergency_merge_actor.actor_id, 0) && actor.bypass_mode == "always"
          if actor.actor_type == local.owner_emergency_merge_actor.actor_type
        ]) &&
        length([for actor in github_repository_ruleset.echomuse.bypass_actors : actor if actor.actor_type != local.owner_emergency_merge_actor.actor_type]) == 0
      ) &&
      one(github_repository_ruleset.echomuse.rules).deletion &&
      one(github_repository_ruleset.echomuse.rules).non_fast_forward &&
      one(one(github_repository_ruleset.echomuse.rules).pull_request).required_approving_review_count == 1 &&
      one(one(github_repository_ruleset.echomuse.rules).pull_request).dismiss_stale_reviews_on_push &&
      one(one(github_repository_ruleset.echomuse.rules).pull_request).require_last_push_approval &&
      one(one(github_repository_ruleset.echomuse.rules).pull_request).required_review_thread_resolution &&
      toset([for check in one(one(github_repository_ruleset.echomuse.rules).required_status_checks).required_check : check.context]) == toset(["CI gate"])
    )
    error_message = "EchoMuse must bootstrap with secret protection and require its CI gate and one current review without a bypass."
  }
}

run "new_capture_repository_requires_current_review_and_ci" {
  command = plan
  assert {
    condition = (
      github_repository.repositories["ha-lg-tv-capture"].visibility == "public" &&
      github_repository.repositories["ha-lg-tv-capture"].has_issues &&
      github_repository.repositories["ha-lg-tv-capture"].allow_auto_merge &&
      one(one(github_repository.repositories["ha-lg-tv-capture"].security_and_analysis).secret_scanning).status == "enabled" &&
      one(one(github_repository.repositories["ha-lg-tv-capture"].security_and_analysis).secret_scanning_push_protection).status == "enabled" &&
      github_workflow_repository_permissions.lg_tv_capture.default_workflow_permissions == "read" &&
      github_workflow_repository_permissions.lg_tv_capture.can_approve_pull_request_reviews &&
      github_repository_ruleset.lg_tv_capture.enforcement == "active" &&
      (
        length([for actor in github_repository_ruleset.lg_tv_capture.bypass_actors : actor if actor.actor_type == local.owner_emergency_merge_actor.actor_type]) == 1 &&
        alltrue([
          for actor in github_repository_ruleset.lg_tv_capture.bypass_actors :
          coalesce(actor.actor_id, 0) == coalesce(local.owner_emergency_merge_actor.actor_id, 0) && actor.bypass_mode == "always"
          if actor.actor_type == local.owner_emergency_merge_actor.actor_type
        ]) &&
        length([for actor in github_repository_ruleset.lg_tv_capture.bypass_actors : actor if actor.actor_type != local.owner_emergency_merge_actor.actor_type]) == 0
      ) &&
      one(one(github_repository_ruleset.lg_tv_capture.rules).pull_request).required_approving_review_count == 1 &&
      one(one(github_repository_ruleset.lg_tv_capture.rules).pull_request).dismiss_stale_reviews_on_push &&
      one(one(github_repository_ruleset.lg_tv_capture.rules).pull_request).require_last_push_approval &&
      one(one(github_repository_ruleset.lg_tv_capture.rules).pull_request).required_review_thread_resolution &&
      toset([for check in one(one(github_repository_ruleset.lg_tv_capture.rules).required_status_checks).required_check : check.context]) == toset(["CI gate"])
    )
    error_message = "The new capture repository must protect secrets and require its CI gate with one current review and the owner bypass."
  }
}

run "capture_release_requires_owner_approval_and_immutable_tags" {
  command = plan
  assert {
    condition = (
      github_repository_environment.lg_tv_capture_release.environment == "release" &&
      one(github_repository_environment.lg_tv_capture_release.reviewers).users == toset([272257197]) &&
      one(github_repository_environment.lg_tv_capture_release.deployment_branch_policy).custom_branch_policies &&
      !one(github_repository_environment.lg_tv_capture_release.deployment_branch_policy).protected_branches &&
      github_repository_environment_deployment_policy.lg_tv_capture_release.branch_pattern == "main" &&
      github_repository_ruleset.lg_tv_capture_release_tags.target == "tag" &&
      github_repository_ruleset.lg_tv_capture_release_tags.enforcement == "active" &&
      length(github_repository_ruleset.lg_tv_capture_release_tags.bypass_actors) == 0 &&
      one(one(github_repository_ruleset.lg_tv_capture_release_tags.conditions).ref_name).include == tolist(["refs/tags/v*"]) &&
      one(github_repository_ruleset.lg_tv_capture_release_tags.rules).deletion &&
      one(github_repository_ruleset.lg_tv_capture_release_tags.rules).update &&
      one(github_repository_ruleset.lg_tv_capture_release_tags.rules).non_fast_forward
    )
    error_message = "Capture releases must use main-only owner approval and immutable version tags without a tag bypass."
  }
}

run "existing_public_rules_require_one_current_review" {
  command = plan
  variables {
    public_security_enforcement_repositories = ["ha-desloc", "ha-desloc-card", "ha-echo-dot", "ha-echo-show-5", "slzb-06-recovery", "rf-airbridge"]
    desloc_quota_review_policy_enabled       = false
  }
  assert {
    condition = length(local.active_public_software_repositories) == 6 && alltrue([
      for policy in [
        github_repository_ruleset.desloc,
        github_repository_ruleset.desloc_card,
        github_repository_ruleset.echo_dot,
        github_repository_ruleset.echo_show_5,
        github_repository_ruleset.slzb_06_recovery,
        github_repository_ruleset.rf_airbridge
        ] : (
        (
          length([for actor in policy.bypass_actors : actor if actor.actor_type == local.owner_emergency_merge_actor.actor_type]) == 1 &&
          alltrue([
            for actor in policy.bypass_actors :
            coalesce(actor.actor_id, 0) == coalesce(local.owner_emergency_merge_actor.actor_id, 0) && actor.bypass_mode == "always"
            if actor.actor_type == local.owner_emergency_merge_actor.actor_type
          ]) &&
          length([for actor in policy.bypass_actors : actor if actor.actor_type != local.owner_emergency_merge_actor.actor_type]) == 0
        ) &&
        one(one(policy.rules).pull_request).required_approving_review_count == 1 &&
        one(one(policy.rules).pull_request).dismiss_stale_reviews_on_push &&
        one(one(policy.rules).pull_request).require_last_push_approval &&
        one(one(policy.rules).pull_request).required_review_thread_resolution
      )
    ])
    error_message = "Every actual public software ruleset must require one current review with the documented owner exception."
  }
}

run "desloc_native_review_fallback_keeps_current_review_and_ci" {
  command = plan
  variables {
    desloc_quota_review_policy_enabled = false
  }
  assert {
    condition = (
      github_repository_ruleset.desloc.enforcement == "active" &&
      toset(one(one(github_repository_ruleset.desloc.conditions).ref_name).include) == toset(["~DEFAULT_BRANCH"]) &&
      length(one(one(github_repository_ruleset.desloc.conditions).ref_name).exclude) == 0 &&
      (
        length([for actor in github_repository_ruleset.desloc.bypass_actors : actor if actor.actor_type == local.owner_emergency_merge_actor.actor_type]) == 1 &&
        alltrue([
          for actor in github_repository_ruleset.desloc.bypass_actors :
          coalesce(actor.actor_id, 0) == coalesce(local.owner_emergency_merge_actor.actor_id, 0) && actor.bypass_mode == "always"
          if actor.actor_type == local.owner_emergency_merge_actor.actor_type
        ]) &&
        length([for actor in github_repository_ruleset.desloc.bypass_actors : actor if actor.actor_type != local.owner_emergency_merge_actor.actor_type]) == 0
      ) &&
      one(github_repository_ruleset.desloc.rules).deletion &&
      one(github_repository_ruleset.desloc.rules).non_fast_forward &&
      one(one(github_repository_ruleset.desloc.rules).pull_request).required_approving_review_count == 1 &&
      one(one(github_repository_ruleset.desloc.rules).pull_request).dismiss_stale_reviews_on_push &&
      one(one(github_repository_ruleset.desloc.rules).pull_request).require_last_push_approval &&
      one(one(github_repository_ruleset.desloc.rules).pull_request).required_review_thread_resolution &&
      one(one(github_repository_ruleset.desloc.rules).required_status_checks).strict_required_status_checks_policy &&
      length(one(one(github_repository_ruleset.desloc.rules).required_status_checks).required_check) == 1 &&
      alltrue([
        for check in one(one(github_repository_ruleset.desloc.rules).required_status_checks).required_check :
        check.context == "CI gate" && check.integration_id == 15368
      ])
    )
    error_message = "Disabling the quota policy must restore one current native approval and retain the strict GitHub Actions CI gate, with the owner bypass."
  }
}

run "empty_optional_activation_cannot_disable_desloc_policy" {
  command = plan
  variables {
    public_security_enforcement_repositories = []
    desloc_quota_review_policy_enabled       = false
  }
  assert {
    condition = (
      local.review_required_public_software_repositories == local.public_software_repositories &&
      (
        length([for actor in github_repository_ruleset.desloc.bypass_actors : actor if actor.actor_type == local.owner_emergency_merge_actor.actor_type]) == 1 &&
        alltrue([
          for actor in github_repository_ruleset.desloc.bypass_actors :
          coalesce(actor.actor_id, 0) == coalesce(local.owner_emergency_merge_actor.actor_id, 0) && actor.bypass_mode == "always"
          if actor.actor_type == local.owner_emergency_merge_actor.actor_type
        ]) &&
        length([for actor in github_repository_ruleset.desloc.bypass_actors : actor if actor.actor_type != local.owner_emergency_merge_actor.actor_type]) == 0
      ) &&
      one(one(github_repository_ruleset.desloc.rules).pull_request).required_approving_review_count == 1 &&
      one(one(github_repository_ruleset.desloc.rules).required_status_checks).strict_required_status_checks_policy &&
      toset([for check in one(one(github_repository_ruleset.desloc.rules).required_status_checks).required_check : check.context]) == toset(["CI gate"])
    )
    error_message = "An explicit empty optional activation list must not remove mandatory DESLOC review or CI."
  }
}

run "desloc_quota_policy_requires_both_trusted_checks_with_owner_exception" {
  command = plan
  assert {
    condition = (
      local.desloc_quota_review_policy_active &&
      contains(local.review_required_public_software_repositories, "ha-desloc") &&
      github_repository_ruleset.desloc.enforcement == "active" &&
      toset(one(one(github_repository_ruleset.desloc.conditions).ref_name).include) == toset(["~DEFAULT_BRANCH"]) &&
      length(one(one(github_repository_ruleset.desloc.conditions).ref_name).exclude) == 0 &&
      (
        length([for actor in github_repository_ruleset.desloc.bypass_actors : actor if actor.actor_type == local.owner_emergency_merge_actor.actor_type]) == 1 &&
        alltrue([
          for actor in github_repository_ruleset.desloc.bypass_actors :
          coalesce(actor.actor_id, 0) == coalesce(local.owner_emergency_merge_actor.actor_id, 0) && actor.bypass_mode == "always"
          if actor.actor_type == local.owner_emergency_merge_actor.actor_type
        ]) &&
        length([for actor in github_repository_ruleset.desloc.bypass_actors : actor if actor.actor_type != local.owner_emergency_merge_actor.actor_type]) == 0
      ) &&
      one(github_repository_ruleset.desloc.rules).deletion &&
      one(github_repository_ruleset.desloc.rules).non_fast_forward &&
      one(one(github_repository_ruleset.desloc.rules).pull_request).required_approving_review_count == 0 &&
      !one(one(github_repository_ruleset.desloc.rules).pull_request).require_last_push_approval &&
      one(one(github_repository_ruleset.desloc.rules).pull_request).dismiss_stale_reviews_on_push &&
      one(one(github_repository_ruleset.desloc.rules).pull_request).required_review_thread_resolution &&
      toset(one(one(github_repository_ruleset.desloc.rules).pull_request).allowed_merge_methods) == toset(["squash"]) &&
      one(one(github_repository_ruleset.desloc.rules).required_status_checks).strict_required_status_checks_policy &&
      length(one(one(github_repository_ruleset.desloc.rules).required_status_checks).required_check) == 2 &&
      toset([for check in one(one(github_repository_ruleset.desloc.rules).required_status_checks).required_check : check.context]) == toset(["CI gate", "review-policy / Evaluate review policy"]) &&
      alltrue([
        for check in one(one(github_repository_ruleset.desloc.rules).required_status_checks).required_check :
        check.integration_id == 15368
      ])
    )
    error_message = "The DESLOC quota policy must atomically replace native approvals with the strict GitHub Actions Review policy check while preserving CI, PRs, threads, history protection and the owner bypass."
  }
}

run "desloc_quota_policy_does_not_change_other_review_policies" {
  command = plan
  variables {
    public_security_enforcement_repositories = ["ha-desloc", "ha-desloc-card", "ha-echo-dot", "ha-echo-show-5", "slzb-06-recovery", "rf-airbridge"]
    desloc_quota_review_policy_enabled       = true
  }
  assert {
    condition = alltrue([
      for policy in [
        github_repository_ruleset.desloc_card,
        github_repository_ruleset.echo_dot,
        github_repository_ruleset.echo_show_5,
        github_repository_ruleset.slzb_06_recovery,
        github_repository_ruleset.rf_airbridge
        ] : (
        (
          length([for actor in policy.bypass_actors : actor if actor.actor_type == local.owner_emergency_merge_actor.actor_type]) == 1 &&
          alltrue([
            for actor in policy.bypass_actors :
            coalesce(actor.actor_id, 0) == coalesce(local.owner_emergency_merge_actor.actor_id, 0) && actor.bypass_mode == "always"
            if actor.actor_type == local.owner_emergency_merge_actor.actor_type
          ]) &&
          length([for actor in policy.bypass_actors : actor if actor.actor_type != local.owner_emergency_merge_actor.actor_type]) == 0
        ) &&
        one(one(policy.rules).pull_request).required_approving_review_count == 1 &&
        one(one(policy.rules).pull_request).dismiss_stale_reviews_on_push &&
        one(one(policy.rules).pull_request).require_last_push_approval &&
        one(one(policy.rules).pull_request).required_review_thread_resolution &&
        alltrue([
          for checks in one(policy.rules).required_status_checks :
          alltrue([for check in checks.required_check : check.context != "review-policy / Evaluate review policy"])
        ])
      )
    ])
    error_message = "Enabling the DESLOC quota exception must not replace native review or add Review policy checks on other repositories, including the card."
  }
}

run "desloc_quota_policy_preserves_card_defaults" {
  command = plan
  variables {
    public_security_enforcement_repositories = []
    desloc_quota_review_policy_enabled       = true
  }
  assert {
    condition = (
      (
        length([for actor in github_repository_ruleset.desloc_card.bypass_actors : actor if actor.actor_type == local.owner_emergency_merge_actor.actor_type]) == 1 &&
        alltrue([
          for actor in github_repository_ruleset.desloc_card.bypass_actors :
          coalesce(actor.actor_id, 0) == coalesce(local.owner_emergency_merge_actor.actor_id, 0) && actor.bypass_mode == "always"
          if actor.actor_type == local.owner_emergency_merge_actor.actor_type
        ]) &&
        length([for actor in github_repository_ruleset.desloc_card.bypass_actors : actor if actor.actor_type != local.owner_emergency_merge_actor.actor_type]) == 0
      ) &&
      one(one(github_repository_ruleset.desloc_card.rules).pull_request).required_approving_review_count == 1 &&
      one(one(github_repository_ruleset.desloc_card.rules).pull_request).require_last_push_approval &&
      one(one(github_repository_ruleset.desloc_card.rules).pull_request).dismiss_stale_reviews_on_push &&
      one(one(github_repository_ruleset.desloc_card.rules).pull_request).required_review_thread_resolution &&
      one(one(github_repository_ruleset.desloc_card.rules).required_status_checks).strict_required_status_checks_policy &&
      toset([for check in one(one(github_repository_ruleset.desloc_card.rules).required_status_checks).required_check : check.context]) == toset(["CI gate"])
    )
    error_message = "DESLOC quota-policy activation must leave the independent card's existing approval, bypass and required CI settings untouched."
  }
}

run "private_repository_preserves_existing_policy" {
  variables {
    public_security_enforcement_repositories = []
    desloc_quota_review_policy_enabled       = true
  }
  command         = plan
  expect_failures = [github_repository_collaborator.desloc_coderabbit["ha-desloc"]]
  override_data {
    target = data.github_repository.public_software["ha-desloc"]
    values = {
      visibility = "private"
      archived   = false
    }
  }
  assert {
    condition = (
      !contains(local.active_public_software_repositories, "ha-desloc") &&
      !local.desloc_quota_review_policy_active &&
      (
        length([for actor in github_repository_ruleset.desloc.bypass_actors : actor if actor.actor_type == local.owner_emergency_merge_actor.actor_type]) == 1 &&
        alltrue([
          for actor in github_repository_ruleset.desloc.bypass_actors :
          coalesce(actor.actor_id, 0) == coalesce(local.owner_emergency_merge_actor.actor_id, 0) && actor.bypass_mode == "always"
          if actor.actor_type == local.owner_emergency_merge_actor.actor_type
        ]) &&
        length([for actor in github_repository_ruleset.desloc.bypass_actors : actor if actor.actor_type != local.owner_emergency_merge_actor.actor_type]) == 1
      ) &&
      one(one(github_repository_ruleset.desloc.rules).pull_request).required_approving_review_count == 0 &&
      !one(one(github_repository_ruleset.desloc.rules).pull_request).require_last_push_approval &&
      !one(one(github_repository_ruleset.desloc.rules).pull_request).dismiss_stale_reviews_on_push &&
      length(one(github_repository_ruleset.desloc.rules).required_status_checks) == 0 &&
      length(github_repository.repositories["ha-desloc"].security_and_analysis) == 0
    )
    error_message = "An excluded repository must retain its existing policy and receive no public security settings."
  }
}

run "archived_repository_preserves_existing_policy" {
  variables {
    public_security_enforcement_repositories = []
    desloc_quota_review_policy_enabled       = true
  }
  command         = plan
  expect_failures = [github_repository_collaborator.desloc_coderabbit["ha-desloc"]]
  override_data {
    target = data.github_repository.public_software["ha-desloc"]
    values = {
      visibility = "public"
      archived   = true
    }
  }
  assert {
    condition = (
      !contains(local.active_public_software_repositories, "ha-desloc") &&
      !local.desloc_quota_review_policy_active &&
      (
        length([for actor in github_repository_ruleset.desloc.bypass_actors : actor if actor.actor_type == local.owner_emergency_merge_actor.actor_type]) == 1 &&
        alltrue([
          for actor in github_repository_ruleset.desloc.bypass_actors :
          coalesce(actor.actor_id, 0) == coalesce(local.owner_emergency_merge_actor.actor_id, 0) && actor.bypass_mode == "always"
          if actor.actor_type == local.owner_emergency_merge_actor.actor_type
        ]) &&
        length([for actor in github_repository_ruleset.desloc.bypass_actors : actor if actor.actor_type != local.owner_emergency_merge_actor.actor_type]) == 1
      ) &&
      one(one(github_repository_ruleset.desloc.rules).pull_request).required_approving_review_count == 0 &&
      !one(one(github_repository_ruleset.desloc.rules).pull_request).require_last_push_approval &&
      !one(one(github_repository_ruleset.desloc.rules).pull_request).dismiss_stale_reviews_on_push &&
      length(one(github_repository_ruleset.desloc.rules).required_status_checks) == 0 &&
      length(github_repository.repositories["ha-desloc"].security_and_analysis) == 0
    )
    error_message = "An excluded repository must retain its existing policy and receive no public security settings."
  }
}

run "desloc_coderabbit_access_remains_limited_to_desloc" {
  command = plan
  assert {
    condition = (
      toset(keys(github_repository_collaborator.desloc_coderabbit)) == toset(["ha-desloc", "ha-desloc-card"]) &&
      alltrue([
        for name, collaborator in github_repository_collaborator.desloc_coderabbit :
        collaborator.repository == name &&
        collaborator.username == "californiantiramisu" &&
        collaborator.permission == "push"
      ])
    )
    error_message = "The DESLOC collaborator resource must remain limited to its two repositories."
  }
}

run "capture_bot_access_grants_only_repository_write" {
  command = plan
  assert {
    condition = (
      github_repository_collaborator.lg_tv_capture_coderabbit.repository == "ha-lg-tv-capture" &&
      github_repository_collaborator.lg_tv_capture_coderabbit.username == "californiantiramisu" &&
      github_repository_collaborator.lg_tv_capture_coderabbit.permission == "push" &&
      (
        length([for actor in github_repository_ruleset.lg_tv_capture.bypass_actors : actor if actor.actor_type == local.owner_emergency_merge_actor.actor_type]) == 1 &&
        alltrue([
          for actor in github_repository_ruleset.lg_tv_capture.bypass_actors :
          coalesce(actor.actor_id, 0) == coalesce(local.owner_emergency_merge_actor.actor_id, 0) && actor.bypass_mode == "always"
          if actor.actor_type == local.owner_emergency_merge_actor.actor_type
        ]) &&
        length([for actor in github_repository_ruleset.lg_tv_capture.bypass_actors : actor if actor.actor_type != local.owner_emergency_merge_actor.actor_type]) == 0
      ) &&
      one(one(github_repository_ruleset.lg_tv_capture.rules).pull_request).required_approving_review_count == 1
    )
    error_message = "Capture bot access must grant only repository Write and preserve review with the documented owner exception."
  }
}

run "capture_bot_access_rejects_private_repository" {
  command = plan
  expect_failures = [
    github_repository_collaborator.lg_tv_capture_coderabbit,
    github_actions_organization_secret_repository.lg_tv_capture_bot_pat,
  ]
  override_data {
    target = data.github_repository.lg_tv_capture_access
    values = {
      visibility = "private"
      archived   = false
    }
  }
}

run "capture_bot_access_rejects_archived_repository" {
  command = plan
  expect_failures = [
    github_repository_collaborator.lg_tv_capture_coderabbit,
    github_actions_organization_secret_repository.lg_tv_capture_bot_pat,
  ]
  override_data {
    target = data.github_repository.lg_tv_capture_access
    values = {
      visibility = "public"
      archived   = true
    }
  }
}

run "capture_bot_secret_access_is_one_existing_secret_membership" {
  command = plan
  override_data {
    target = data.github_repository.lg_tv_capture_access
    values = {
      repo_id    = 1418228196
      visibility = "public"
      archived   = false
    }
  }
  assert {
    condition = (
      github_actions_organization_secret_repository.lg_tv_capture_bot_pat.secret_name == "BOT_PAT" &&
      github_actions_organization_secret_repository.lg_tv_capture_bot_pat.repository_id == 1418228196
    )
    error_message = "Only the LG TV capture repository may be added to the existing BOT_PAT allowlist."
  }
}

run "profile_requires_review_without_a_synthetic_ci_gate_or_private_changes" {
  command = plan
  assert {
    condition = (
      (
        length([for actor in github_repository_ruleset.profile.bypass_actors : actor if actor.actor_type == local.owner_emergency_merge_actor.actor_type]) == 1 &&
        alltrue([
          for actor in github_repository_ruleset.profile.bypass_actors :
          coalesce(actor.actor_id, 0) == coalesce(local.owner_emergency_merge_actor.actor_id, 0) && actor.bypass_mode == "always"
          if actor.actor_type == local.owner_emergency_merge_actor.actor_type
        ]) &&
        length([for actor in github_repository_ruleset.profile.bypass_actors : actor if actor.actor_type != local.owner_emergency_merge_actor.actor_type]) == 0
      ) &&
      one(one(github_repository_ruleset.profile.rules).pull_request).required_approving_review_count == 1 &&
      one(one(github_repository_ruleset.profile.rules).pull_request).dismiss_stale_reviews_on_push &&
      one(one(github_repository_ruleset.profile.rules).pull_request).require_last_push_approval &&
      one(one(github_repository_ruleset.profile.rules).pull_request).required_review_thread_resolution &&
      length(one(github_repository_ruleset.profile.rules).required_status_checks) == 0 &&
      one(github_repository_ruleset.profile.rules).deletion &&
      one(github_repository_ruleset.profile.rules).non_fast_forward &&
      length(github_repository.repositories[".github"].security_and_analysis) == 0
    )
    error_message = "The public profile must require one current review with only the owner bypass, without inventing a CI gate or changing its own security settings."
  }
}

run "new_public_button_repository_has_protections_without_live_lookup" {
  command = plan
  assert {
    condition = (
      github_repository.repositories["zigbee-direct-button"].visibility == "public" &&
      one(one(github_repository.repositories["zigbee-direct-button"].security_and_analysis).secret_scanning).status == "enabled" &&
      one(one(github_repository.repositories["zigbee-direct-button"].security_and_analysis).secret_scanning_push_protection).status == "enabled" &&
      (
        length([for actor in github_repository_ruleset.zigbee_direct_button.bypass_actors : actor if actor.actor_type == local.owner_emergency_merge_actor.actor_type]) == 1 &&
        alltrue([
          for actor in github_repository_ruleset.zigbee_direct_button.bypass_actors :
          coalesce(actor.actor_id, 0) == coalesce(local.owner_emergency_merge_actor.actor_id, 0) && actor.bypass_mode == "always"
          if actor.actor_type == local.owner_emergency_merge_actor.actor_type
        ]) &&
        length([for actor in github_repository_ruleset.zigbee_direct_button.bypass_actors : actor if actor.actor_type != local.owner_emergency_merge_actor.actor_type]) == 0
      ) &&
      one(one(github_repository_ruleset.zigbee_direct_button.rules).pull_request).required_approving_review_count == 1 &&
      one(one(github_repository_ruleset.zigbee_direct_button.rules).pull_request).dismiss_stale_reviews_on_push &&
      one(one(github_repository_ruleset.zigbee_direct_button.rules).pull_request).require_last_push_approval &&
      one(one(github_repository_ruleset.zigbee_direct_button.rules).pull_request).required_review_thread_resolution
    )
    error_message = "The new public button repository must bootstrap with secret protection and the same review policy."
  }
}

run "new_public_conversion_repository_has_protections_without_live_lookup" {
  command = plan
  assert {
    condition = (
      github_repository.repositories["ha-tuya-esphome"].visibility == "public" &&
      one(one(github_repository.repositories["ha-tuya-esphome"].security_and_analysis).secret_scanning).status == "enabled" &&
      one(one(github_repository.repositories["ha-tuya-esphome"].security_and_analysis).secret_scanning_push_protection).status == "enabled" &&
      toset(one(one(github_repository_ruleset.tuya_esphome.conditions).ref_name).include) == toset(["~DEFAULT_BRANCH"]) &&
      length(one(one(github_repository_ruleset.tuya_esphome.conditions).ref_name).exclude) == 0 &&
      (
        length([for actor in github_repository_ruleset.tuya_esphome.bypass_actors : actor if actor.actor_type == local.owner_emergency_merge_actor.actor_type]) == 1 &&
        alltrue([
          for actor in github_repository_ruleset.tuya_esphome.bypass_actors :
          coalesce(actor.actor_id, 0) == coalesce(local.owner_emergency_merge_actor.actor_id, 0) && actor.bypass_mode == "always"
          if actor.actor_type == local.owner_emergency_merge_actor.actor_type
        ]) &&
        length([for actor in github_repository_ruleset.tuya_esphome.bypass_actors : actor if actor.actor_type != local.owner_emergency_merge_actor.actor_type]) == 0
      ) &&
      one(one(github_repository_ruleset.tuya_esphome.rules).pull_request).required_approving_review_count == 1 &&
      one(one(github_repository_ruleset.tuya_esphome.rules).pull_request).dismiss_stale_reviews_on_push &&
      one(one(github_repository_ruleset.tuya_esphome.rules).pull_request).require_last_push_approval &&
      one(one(github_repository_ruleset.tuya_esphome.rules).pull_request).required_review_thread_resolution
    )
    error_message = "The new conversion repository must require secret protection and one current review with the documented owner exception."
  }
}

run "home_assistant_predecessor_keeps_private_identity" {
  command = plan
  assert {
    condition = (
      github_repository.repositories["home-assistant"].name == "home-assistant-private" &&
      github_repository.repositories["home-assistant"].visibility == "private" &&
      length(github_repository.repositories["home-assistant"].security_and_analysis) == 0
    )
    error_message = "The old repository history must remain private at its existing resource address."
  }
}

run "published_component_repositories_are_public_with_secret_protection" {
  command = plan
  assert {
    condition = (
      github_repository.repositories["automations"].visibility == "public" &&
      github_repository.repositories["scripts"].visibility == "public" &&
      one(one(github_repository.repositories["automations"].security_and_analysis).secret_scanning).status == "enabled" &&
      one(one(github_repository.repositories["automations"].security_and_analysis).secret_scanning_push_protection).status == "enabled" &&
      one(one(github_repository.repositories["scripts"].security_and_analysis).secret_scanning).status == "enabled" &&
      one(one(github_repository.repositories["scripts"].security_and_analysis).secret_scanning_push_protection).status == "enabled" &&
      github_repository.repositories["automations"].has_issues &&
      github_repository.repositories["scripts"].has_issues
    )
    error_message = "The published automations and scripts repositories must stay public with secret protection and their issue trackers."
  }
}

run "public_home_assistant_has_fresh_history_and_least_privilege_ci" {
  command = plan
  assert {
    condition = (
      github_repository.home_assistant_public.name == "home-assistant" &&
      github_repository.home_assistant_public.visibility == "public" &&
      !github_repository.home_assistant_public.auto_init &&
      one(one(github_repository.home_assistant_public.security_and_analysis).secret_scanning).status == "enabled" &&
      one(one(github_repository.home_assistant_public.security_and_analysis).secret_scanning_push_protection).status == "enabled" &&
      github_workflow_repository_permissions.home_assistant_public.default_workflow_permissions == "read" &&
      github_workflow_repository_permissions.home_assistant_public.can_approve_pull_request_reviews
    )
    error_message = "The new repository must start empty, protect secrets, retain read-only token defaults, and allow explicitly scoped PR approval jobs."
  }
}

run "public_home_assistant_protects_reviewed_main" {
  command = plan
  assert {
    condition = (
      github_branch_default.home_assistant_public.branch == "main" &&
      github_repository_ruleset.home_assistant_public.enforcement == "active" &&
      (
        length([for actor in github_repository_ruleset.home_assistant_public.bypass_actors : actor if actor.actor_type == local.owner_emergency_merge_actor.actor_type]) == 1 &&
        alltrue([
          for actor in github_repository_ruleset.home_assistant_public.bypass_actors :
          coalesce(actor.actor_id, 0) == coalesce(local.owner_emergency_merge_actor.actor_id, 0) && actor.bypass_mode == "always"
          if actor.actor_type == local.owner_emergency_merge_actor.actor_type
        ]) &&
        length([for actor in github_repository_ruleset.home_assistant_public.bypass_actors : actor if actor.actor_type != local.owner_emergency_merge_actor.actor_type]) == 0
      ) &&
      one(github_repository_ruleset.home_assistant_public.rules).deletion &&
      one(github_repository_ruleset.home_assistant_public.rules).non_fast_forward &&
      one(one(github_repository_ruleset.home_assistant_public.rules).pull_request).required_approving_review_count == 1 &&
      one(one(github_repository_ruleset.home_assistant_public.rules).pull_request).dismiss_stale_reviews_on_push &&
      one(one(github_repository_ruleset.home_assistant_public.rules).pull_request).require_last_push_approval &&
      one(one(github_repository_ruleset.home_assistant_public.rules).pull_request).required_review_thread_resolution &&
      one(one(github_repository_ruleset.home_assistant_public.rules).required_status_checks).strict_required_status_checks_policy &&
      toset([for check in one(one(github_repository_ruleset.home_assistant_public.rules).required_status_checks).required_check : check.context]) == toset(["CI gate", "check-0 / validate", "check-0 / maintenance-runtime"]) &&
      length(one(one(github_repository_ruleset.home_assistant_public.rules).required_status_checks).required_check) == 3 &&
      alltrue([
        for check in one(one(github_repository_ruleset.home_assistant_public.rules).required_status_checks).required_check :
        check.integration_id == 15368
      ])
    )
    error_message = "Public Home Assistant main must require current reviews, resolved threads, and all three strict GitHub Actions checks under their reusable-workflow names, without a bypass."
  }
}

run "empty_activation_cannot_disable_four_public_review_policies" {
  command = plan
  variables {
    public_security_enforcement_repositories = []
  }
  assert {
    condition = alltrue([
      for policy in [
        github_repository_ruleset.desloc_card,
        github_repository_ruleset.echo_dot,
        github_repository_ruleset.echo_show_5,
        github_repository_ruleset.slzb_06_recovery
        ] : (
        (
          length([for actor in policy.bypass_actors : actor if actor.actor_type == local.owner_emergency_merge_actor.actor_type]) == 1 &&
          alltrue([
            for actor in policy.bypass_actors :
            coalesce(actor.actor_id, 0) == coalesce(local.owner_emergency_merge_actor.actor_id, 0) && actor.bypass_mode == "always"
            if actor.actor_type == local.owner_emergency_merge_actor.actor_type
          ]) &&
          length([for actor in policy.bypass_actors : actor if actor.actor_type != local.owner_emergency_merge_actor.actor_type]) == 0
        ) &&
        one(one(policy.rules).pull_request).required_approving_review_count == 1 &&
        one(one(policy.rules).pull_request).require_last_push_approval &&
        one(one(policy.rules).pull_request).dismiss_stale_reviews_on_push &&
        one(one(policy.rules).required_status_checks).strict_required_status_checks_policy &&
        length(one(one(policy.rules).required_status_checks).required_check) == 1 &&
        one(one(one(policy.rules).required_status_checks).required_check).context == "CI gate" &&
        one(one(one(policy.rules).required_status_checks).required_check).integration_id == 15368
      )
    ])
    error_message = "All four public projects must retain one current independent review and only the owner bypass even with an empty legacy activation list."
  }
}

run "existing_ci_and_auto_merge_settings_are_preserved" {
  command = plan
  assert {
    condition = (
      github_repository.repositories["zigbee-direct-button"].allow_auto_merge &&
      github_repository.repositories["ha-tuya-esphome"].allow_auto_merge &&
      github_repository.repositories["ha-desloc-card"].allow_auto_merge &&
      !github_repository.repositories[".github"].allow_auto_merge &&
      one(one(github_repository_ruleset.desloc_card.rules).required_status_checks).strict_required_status_checks_policy &&
      length(one(one(github_repository_ruleset.desloc_card.rules).required_status_checks).required_check) == 1 &&
      alltrue([
        for check in one(one(github_repository_ruleset.desloc_card.rules).required_status_checks).required_check :
        check.context == "CI gate" && check.integration_id == 15368
      ]) &&
      toset([for check in one(one(github_repository_ruleset.zigbee_direct_button.rules).required_status_checks).required_check : check.context]) == toset(["CI gate", "test"]) &&
      toset([for check in one(one(github_repository_ruleset.tuya_esphome.rules).required_status_checks).required_check : check.context]) == toset(["check"]) &&
      toset([for check in one(one(github_repository_ruleset.echo_show_5.rules).required_status_checks).required_check : check.context]) == toset(["CI gate"])
    )
    error_message = "The existing automatic merge and mandatory CI settings must not regress."
  }
}

run "echomuse_bot_uses_existing_secret_and_repository_write" {
  command = plan
  override_data {
    target = data.github_repository.echomuse_access
    values = {
      visibility = "public"
      archived   = false
      repo_id    = 12345
    }
  }
  assert {
    condition = (
      github_repository.repositories["ha-echomuse"].allow_auto_merge &&
      github_workflow_repository_permissions.echomuse.default_workflow_permissions == "read" &&
      github_workflow_repository_permissions.echomuse.can_approve_pull_request_reviews &&
      github_repository_collaborator.echomuse_bot.repository == "ha-echomuse" &&
      github_repository_collaborator.echomuse_bot.username == "californiantiramisu" &&
      github_repository_collaborator.echomuse_bot.permission == "push" &&
      github_actions_organization_secret_repository.echomuse_bot_pat.secret_name == "BOT_PAT" &&
      github_actions_organization_secret_repository.echomuse_bot_pat.repository_id == 12345
    )
    error_message = "EchoMuse must use independent bot write access, read-only token defaults, and one existing secret membership."
  }
}

run "echomuse_bot_rejects_private_repository" {
  command = plan
  override_data {
    target = data.github_repository.echomuse_access
    values = {
      visibility = "private"
      archived   = false
    }
  }
  expect_failures = [
    github_repository_collaborator.echomuse_bot,
    github_actions_organization_secret_repository.echomuse_bot_pat,
  ]
}

run "echomuse_bot_rejects_archived_repository" {
  command = plan
  override_data {
    target = data.github_repository.echomuse_access
    values = {
      visibility = "public"
      archived   = true
    }
  }
  expect_failures = [
    github_repository_collaborator.echomuse_bot,
    github_actions_organization_secret_repository.echomuse_bot_pat,
  ]
}

run "rf_airbridge_requires_current_review_and_actual_ci_by_default" {
  command = plan
  variables {
    public_security_enforcement_repositories = []
  }
  assert {
    condition = (
      github_repository_ruleset.rf_airbridge.enforcement == "active" &&
      toset(one(one(github_repository_ruleset.rf_airbridge.conditions).ref_name).include) == toset(["~DEFAULT_BRANCH"]) &&
      (
        length([for actor in github_repository_ruleset.rf_airbridge.bypass_actors : actor if actor.actor_type == local.owner_emergency_merge_actor.actor_type]) == 1 &&
        alltrue([
          for actor in github_repository_ruleset.rf_airbridge.bypass_actors :
          coalesce(actor.actor_id, 0) == coalesce(local.owner_emergency_merge_actor.actor_id, 0) && actor.bypass_mode == "always"
          if actor.actor_type == local.owner_emergency_merge_actor.actor_type
        ]) &&
        length([for actor in github_repository_ruleset.rf_airbridge.bypass_actors : actor if actor.actor_type != local.owner_emergency_merge_actor.actor_type]) == 0
      ) &&
      one(one(github_repository_ruleset.rf_airbridge.rules).pull_request).required_approving_review_count == 1 &&
      one(one(github_repository_ruleset.rf_airbridge.rules).pull_request).dismiss_stale_reviews_on_push &&
      one(one(github_repository_ruleset.rf_airbridge.rules).pull_request).require_last_push_approval &&
      one(one(github_repository_ruleset.rf_airbridge.rules).pull_request).required_review_thread_resolution &&
      one(one(github_repository_ruleset.rf_airbridge.rules).required_status_checks).strict_required_status_checks_policy &&
      toset([for check in one(one(github_repository_ruleset.rf_airbridge.rules).required_status_checks).required_check : check.context]) == toset(["test", "Compile ESPHome example"]) &&
      alltrue([for check in one(one(github_repository_ruleset.rf_airbridge.rules).required_status_checks).required_check : check.integration_id == 15368])
    )
    error_message = "RF Airbridge must require one current approval and both actual GitHub Actions validation jobs, with the documented owner exception."
  }
}

run "rf_airbridge_private_keeps_existing_policy" {
  command = plan
  override_data {
    target = data.github_repository.public_software["rf-airbridge"]
    values = {
      visibility = "private"
      archived   = false
    }
  }
  assert {
    condition = (
      (
        length([for actor in github_repository_ruleset.rf_airbridge.bypass_actors : actor if actor.actor_type == local.owner_emergency_merge_actor.actor_type]) == 1 &&
        alltrue([
          for actor in github_repository_ruleset.rf_airbridge.bypass_actors :
          coalesce(actor.actor_id, 0) == coalesce(local.owner_emergency_merge_actor.actor_id, 0) && actor.bypass_mode == "always"
          if actor.actor_type == local.owner_emergency_merge_actor.actor_type
        ]) &&
        length([for actor in github_repository_ruleset.rf_airbridge.bypass_actors : actor if actor.actor_type != local.owner_emergency_merge_actor.actor_type]) == 1
      ) &&
      one(one(github_repository_ruleset.rf_airbridge.rules).pull_request).required_approving_review_count == 0 &&
      length(one(github_repository_ruleset.rf_airbridge.rules).required_status_checks) == 0
    )
    error_message = "Public review and CI activation must not change an excluded RF Airbridge repository."
  }
}

run "rf_airbridge_archived_keeps_existing_policy" {
  command = plan
  override_data {
    target = data.github_repository.public_software["rf-airbridge"]
    values = {
      visibility = "public"
      archived   = true
    }
  }
  assert {
    condition = (
      (
        length([for actor in github_repository_ruleset.rf_airbridge.bypass_actors : actor if actor.actor_type == local.owner_emergency_merge_actor.actor_type]) == 1 &&
        alltrue([
          for actor in github_repository_ruleset.rf_airbridge.bypass_actors :
          coalesce(actor.actor_id, 0) == coalesce(local.owner_emergency_merge_actor.actor_id, 0) && actor.bypass_mode == "always"
          if actor.actor_type == local.owner_emergency_merge_actor.actor_type
        ]) &&
        length([for actor in github_repository_ruleset.rf_airbridge.bypass_actors : actor if actor.actor_type != local.owner_emergency_merge_actor.actor_type]) == 1
      ) &&
      one(one(github_repository_ruleset.rf_airbridge.rules).pull_request).required_approving_review_count == 0 &&
      length(one(github_repository_ruleset.rf_airbridge.rules).required_status_checks) == 0
    )
    error_message = "Public review and CI activation must not change an excluded RF Airbridge repository."
  }
}

run "permanent_branch_bypass_is_limited_to_the_owner" {
  command = plan
  assert {
    condition = (
      local.owner_emergency_merge_actor.actor_type == "OrganizationAdmin" &&
      local.owner_emergency_merge_actor.actor_id == null &&
      local.owner_emergency_merge_actor.bypass_mode == "always"
    )
    error_message = "Only organization owners receive the permanent branch bypass; repository roles and automation receive no additional grant."
  }
}

run "published_homepages_preserve_routes_and_stay_explicit" {
  command = plan
  assert {
    condition = (
      github_repository.repositories["ha-desloc"].homepage_url == "https://ha-homelab.github.io/ha-desloc/" &&
      github_repository.repositories["ha-desloc-card"].homepage_url == "https://ha-homelab.github.io/ha-desloc/#dashboard" &&
      github_repository.repositories["ha-radio-hub"].homepage_url == "https://ha-homelab.github.io/ha-radio-hub/" &&
      alltrue([
        for name, repository in github_repository.repositories :
        repository.homepage_url == null || repository.homepage_url == ""
        if !contains(["ha-desloc", "ha-desloc-card", "ha-radio-hub"], name)
      ])
    )
    error_message = "Keep the published Pages and DESLOC wiki routes as the only explicit homepages; no other repository gets one."
  }
}
