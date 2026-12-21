mock_provider "github" {
  override_during = plan
  mock_data "github_repository" {
    defaults = {
      visibility = "public"
      archived   = false
    }
  }
}

run "public_ruview_requires_hosted_ci_and_independent_review" {
  command = plan
  override_resource {
    override_during = plan

    target = github_repository.ruview_home_sensing
    values = {
      repo_id = 424242
    }
  }
  assert {
    condition = (
      github_repository.ruview_home_sensing.visibility == "public" &&
      !github_repository.ruview_home_sensing.auto_init &&
      github_repository.ruview_home_sensing.archive_on_destroy &&
      github_repository.ruview_home_sensing.allow_auto_merge &&
      one(one(github_repository.ruview_home_sensing.security_and_analysis).secret_scanning).status == "enabled" &&
      one(one(github_repository.ruview_home_sensing.security_and_analysis).secret_scanning_push_protection).status == "enabled" &&
      github_actions_variable.ruview_home_sensing_hosted.value == "github" &&
      github_actions_variable.ruview_home_sensing_hosted.variable_name == "CI_RUNNER_MODE" &&
      github_workflow_repository_permissions.ruview_home_sensing.default_workflow_permissions == "read" &&
      github_workflow_repository_permissions.ruview_home_sensing.can_approve_pull_request_reviews &&
      github_repository_collaborator.ruview_home_sensing_bot.repository == "ruview-home-sensing" &&
      github_repository_collaborator.ruview_home_sensing_bot.username == "californiantiramisu" &&
      github_repository_collaborator.ruview_home_sensing_bot.permission == "push" &&
      github_actions_organization_secret_repository.ruview_home_sensing_bot.secret_name == "BOT_PAT" &&
      github_actions_organization_secret_repository.ruview_home_sensing_bot.repository_id == github_repository.ruview_home_sensing.repo_id &&
      github_issue_label.ruview_home_sensing_automerge.repository == "ruview-home-sensing" &&
      github_issue_label.ruview_home_sensing_automerge.name == "automerge" &&
      github_issue_label.ruview_home_sensing_autoapprove.repository == "ruview-home-sensing" &&
      github_issue_label.ruview_home_sensing_autoapprove.name == "auto-approve" &&
      github_repository_ruleset.ruview_home_sensing.enforcement == "active" &&
      github_repository_ruleset.ruview_home_sensing_tags.enforcement == "active" &&
      one(github_repository_ruleset.ruview_home_sensing_tags.rules).update &&
      one(github_repository_ruleset.ruview_home_sensing_tags.rules).deletion &&
      length(github_repository_ruleset.ruview_home_sensing_tags.bypass_actors) == 0 &&
      (
        length([for actor in github_repository_ruleset.ruview_home_sensing.bypass_actors : actor if actor.actor_type == local.owner_emergency_merge_actor.actor_type]) == 1 &&
        alltrue([
          for actor in github_repository_ruleset.ruview_home_sensing.bypass_actors :
          coalesce(actor.actor_id, 0) == coalesce(local.owner_emergency_merge_actor.actor_id, 0) && actor.bypass_mode == "always"
          if actor.actor_type == local.owner_emergency_merge_actor.actor_type
        ]) &&
        length([for actor in github_repository_ruleset.ruview_home_sensing.bypass_actors : actor if actor.actor_type != local.owner_emergency_merge_actor.actor_type]) == 0
      ) &&
      one(one(github_repository_ruleset.ruview_home_sensing.rules).pull_request).required_approving_review_count == 1 &&
      one(one(github_repository_ruleset.ruview_home_sensing.rules).pull_request).require_last_push_approval &&
      { for check in one(one(github_repository_ruleset.ruview_home_sensing.rules).required_status_checks).required_check : check.context => check.integration_id } == {
        "Public CI gate"             = 15368
        "security / CodeQL Analysis" = 15368
      }
    )
    error_message = "The public RuView implementation must use GitHub-hosted CI, secret protection, a read-only token and independent approval with only the documented owner exception."
  }
}
