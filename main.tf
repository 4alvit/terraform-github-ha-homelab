locals {
  repositories = {
    ha-radio-hub = {
      homepage_url           = "https://ha-homelab.github.io/ha-radio-hub/"
      description            = "Modular PoE Home Assistant radio hub: Zigbee, local Thread OTBR, Bluetooth proxy, ZAC93, CC1101, LD2450 and BME680 with printable enclosure"
      visibility             = "public"
      has_issues             = true
      enable_secret_scanning = true
      topics                 = ["home-assistant", "poe", "thread", "zigbee", "esphome", "z-wave", "3d-printing", "bme680"]
    }
    ha-entity-migrations = {
      description            = "Offline semantic Home Assistant entity migration plans with role and hardware ownership"
      visibility             = "public"
      has_issues             = true
      has_wiki               = true
      enable_secret_scanning = true
      allow_auto_merge       = true
      topics                 = ["home-assistant", "python", "migration", "automation", "i18n"]
    }
    ha-meter-contracts = {
      description            = "Validate Home Assistant meter topology, provenance, calibration evidence and aggregation"
      visibility             = "public"
      has_issues             = true
      has_wiki               = true
      enable_secret_scanning = true
      allow_auto_merge       = true
      topics                 = ["home-assistant", "energy", "metering", "python", "i18n"]
    }
    ha-scenario-tests = {
      description            = "Run bounded synthetic scenarios in a real isolated Home Assistant automation engine"
      visibility             = "public"
      has_issues             = true
      has_wiki               = true
      enable_secret_scanning = true
      allow_auto_merge       = true
      topics                 = ["home-assistant", "testing", "automation", "python", "i18n"]
    }
    assist-scenario-lab = {
      description            = "Offline voice scenario evidence: protocol completion, observed actions and audible responses"
      visibility             = "public"
      has_issues             = true
      has_wiki               = true
      enable_secret_scanning = true
      allow_auto_merge       = true
      topics                 = ["home-assistant", "assist", "voice-assistant", "testing", "i18n"]
    }
    zac93-esp32 = {
      has_wiki               = true
      description            = "Illustrated Zooz ZAC93 Z-Wave bridge guide for ESP32-WROOM and ESP32-S3, ESPHome, Z-Wave JS and Home Assistant"
      visibility             = "public"
      has_issues             = true
      enable_secret_scanning = true
      allow_auto_merge       = true
      topics                 = ["zac93", "z-wave", "esphome", "esp32", "esp32-s3", "home-assistant", "zwave-js", "diy"]
    }
    ha-lg-tv-capture = {
      description            = "LG webOS TV screen capture for Home Assistant: reusable capture tooling and integrations"
      visibility             = "public"
      has_issues             = true
      enable_secret_scanning = true
      allow_auto_merge       = true
      topics                 = ["home-assistant", "lg", "webos", "screen-capture", "python"]
    }
    zigbee-direct-button = {
      description            = "Direct Zigbee group control for Tuya buttons: short-press toggle, hold-to-off, reproducible firmware and Home Assistant guides"
      visibility             = "public"
      has_issues             = true
      enable_secret_scanning = true
      allow_auto_merge       = true
      topics                 = ["zigbee", "tuya", "home-assistant", "zha", "firmware", "tlsr8258"]
    }
    rf-airbridge = {
      description = "ESPHome CC1101 RF gateway: MQTT code discovery, Home Assistant automation and transmission, with preserved motion sensors"
      visibility  = "public"
      has_issues  = true
      topics      = ["esphome", "cc1101", "mqtt", "home-assistant", "433mhz", "rf"]
    }
    slzb-06-recovery = {
      description = "SMLIGHT SLZB-06 backup, core and Zigbee coordinator upgrades, tested legacy Ethernet recovery tools, and troubleshooting"
      visibility  = "public"
      has_issues  = true
      topics      = ["smlight", "slzb-06", "zigbee", "home-assistant", "firmware", "recovery"]
    }
    ha-tuya-esphome = {
      description            = "Convert legacy Tuya ESP8266 plugs to ESPHome: a reproducible Linux flashing station, troubleshooting, and Home Assistant Matter bridge integration for Google Home and Alexa"
      visibility             = "public"
      has_issues             = true
      enable_secret_scanning = true
      allow_auto_merge       = true
      topics                 = ["alexa", "esp8266", "esphome", "google-home", "home-assistant", "matter", "tuya-convert"]
    }
    ha-echo-show-5 = {
      description = "Reuse Echo Show 5 Gen2 with Android and Home Assistant: amonet and TWRP conversion, verified backups, LineageOS installation and Companion setup"
      visibility  = "public"
      has_issues  = true
      topics      = ["amazon-echo", "android", "echo-show-5", "home-assistant", "lineageos", "twrp"]
    }
    ha-echo-dot = {
      description = "Reuse Echo Dot 2 with EchoLocal and Home Assistant: conversion guide, Russian wake-word training, exact-runtime evaluation and HA setup"
      visibility  = "public"
      has_issues  = true
      topics      = ["amazon-echo", "echo-dot", "echolocal", "home-assistant", "microwakeword", "voice-assistant"]
    }
    ha-echomuse = {
      description            = "Reproducible EchoMuse deployment and Home Assistant integration for repurposed Echo Dot 2 devices"
      visibility             = "public"
      has_issues             = true
      has_wiki               = true
      enable_secret_scanning = true
      allow_auto_merge       = true
      topics                 = ["amazon-echo", "echo-dot", "echomuse", "home-assistant", "openwakeword", "voice-assistant"]
    }
    ha-desloc = {
      homepage_url     = "https://ha-homelab.github.io/ha-desloc/"
      description      = "Unofficial DESLOC C100 Plus cloud integration for Home Assistant: lock control, state, battery and Wi-Fi signal"
      visibility       = "public"
      has_issues       = true
      allow_auto_merge = true
      topics           = ["desloc", "hacs", "home-assistant", "home-assistant-custom-component", "smart-lock", "python"]
    }
    ha-desloc-card = {
      homepage_url     = "https://ha-homelab.github.io/ha-desloc/#dashboard"
      description      = "Home Assistant Lovelace card for DESLOC locks: state, battery, Wi-Fi signal and confirmed unlock controls"
      visibility       = "public"
      has_issues       = true
      allow_auto_merge = true
      topics           = ["desloc", "hacs", "home-assistant", "lovelace-custom-card", "smart-lock", "javascript"]
    }
    ha-jbd-bms-card = {
      description            = "Colorful Home Assistant dashboard card for JBD battery telemetry and individual cell voltages, independent of Victron and Cerbo"
      visibility             = "public"
      has_issues             = true
      enable_secret_scanning = true
      allow_auto_merge       = true
      topics                 = ["battery", "bms", "esphome", "hacs", "home-assistant", "jbd", "lovelace-custom-card", "mqtt"]
    }
    autel-ev-ocpp-proxy = {
      description            = "OCPP 1.6-J proxy that keeps an Autel MaxiCharger on its vendor CSMS while mirroring every session to Home Assistant, with Docker, systemd, Raspberry Pi and k3s deployment guides"
      visibility             = "public"
      has_issues             = true
      enable_secret_scanning = true
      allow_auto_merge       = true
      topics                 = ["ocpp", "autel", "ev-charging", "home-assistant", "python", "k3s", "docker"]
    }
    automations = {
      description            = "Home Assistant automations: documented behavior, stable identities, and validated YAML"
      visibility             = "public"
      has_issues             = true
      enable_secret_scanning = true
      topics                 = ["home-assistant", "home-automation", "yaml"]
    }
    scripts = {
      description            = "Reusable Home Assistant scripts with documented inputs and validated YAML"
      visibility             = "public"
      has_issues             = true
      enable_secret_scanning = true
      topics                 = ["home-assistant", "home-automation", "yaml"]
    }
    home-assistant = {
      name        = "home-assistant-private"
      description = "Home Assistant configuration, deployment guidance, and integration contracts"
      visibility  = "private"
      topics      = ["home-assistant", "home-automation", "k3s", "kubernetes"]
    }
    home-floorplan-3d = {
      description = "Private residential floor plan, reproducible 3D models, and Home Assistant device placement"
      visibility  = "private"
      topics      = ["home-assistant", "floorplan", "gltf", "usdz", "3d"]
    }
    ".github" = {
      description = "HA Homelab organization profile and original visual identity"
      visibility  = "public"
      topics      = ["home-assistant", "homelab", "github-profile"]
    }
  }
}

# Require current independent review and both publication checks for the guide.
# The separate organization-owner bypass also permits maintenance updates.
resource "github_repository_ruleset" "zac93_publication" {
  name        = "Protect main"
  repository  = github_repository.repositories["zac93-esp32"].name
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
      dismiss_stale_reviews_on_push     = true
      require_last_push_approval        = true
      required_approving_review_count   = 1
      required_review_thread_resolution = true
    }
    required_status_checks {
      strict_required_status_checks_policy = true
      required_check {
        context        = "check"
        integration_id = 15368
      }
      required_check {
        context        = "secrets"
        integration_id = 15368
      }
    }
  }

  depends_on = [github_branch_default.main["zac93-esp32"]]
}

# Public conversion tooling follows the existing public-repository policy.
resource "github_repository_ruleset" "tuya_esphome" {
  name        = "Protect main"
  repository  = github_repository.repositories["ha-tuya-esphome"].name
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
    required_status_checks {
      strict_required_status_checks_policy = true
      required_check {
        context        = "check"
        integration_id = 15368
      }
    }
  }
}

# Terraform owns repository settings. Each repository owns its own files and CI.
resource "github_repository" "repositories" {
  dynamic "security_and_analysis" {
    for_each = each.value.visibility == "public" && (try(each.value.enable_secret_scanning, false) || contains(local.active_public_software_repositories, each.key)) ? [true] : []
    content {
      secret_scanning {
        status = "enabled"
      }
      secret_scanning_push_protection {
        status = "enabled"
      }
    }
  }

  for_each = local.repositories

  name         = try(each.value.name, each.key)
  description  = each.value.description
  homepage_url = try(each.value.homepage_url, null)
  visibility   = each.value.visibility
  topics       = each.value.topics

  auto_init       = true
  has_issues      = try(each.value.has_issues, each.value.visibility == "private")
  has_projects    = false
  has_wiki        = try(each.value.has_wiki, false)
  has_discussions = false

  allow_merge_commit     = false
  allow_squash_merge     = true
  allow_rebase_merge     = false
  allow_auto_merge       = try(each.value.allow_auto_merge, false)
  delete_branch_on_merge = true

  squash_merge_commit_title   = "PR_TITLE"
  squash_merge_commit_message = "PR_BODY"

  archive_on_destroy = true

  lifecycle {
    prevent_destroy = true
    # Pages has a dedicated owner; do not also reconcile its nested legacy block.
    ignore_changes = [pages]
  }
}

# A newly provisioned repository cannot yet be queried by the public-software
# data source. Its declared public visibility enables the same secret protections
# immediately; the initial source is published before this ruleset is activated.
resource "github_repository_ruleset" "zigbee_direct_button" {
  name        = "Protect main"
  repository  = github_repository.repositories["zigbee-direct-button"].name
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
    required_status_checks {
      strict_required_status_checks_policy = true
      required_check {
        context        = "CI gate"
        integration_id = 15368
      }
      required_check {
        context        = "test"
        integration_id = 15368
      }
    }
  }
}

resource "github_branch_default" "main" {
  for_each   = github_repository.repositories
  repository = each.value.name
  branch     = "main"
}

resource "github_repository_vulnerability_alerts" "repositories" {
  for_each   = github_repository.repositories
  repository = each.value.name
}

resource "github_repository_dependabot_security_updates" "repositories" {
  for_each   = github_repository.repositories
  repository = each.value.id
  enabled    = false
  depends_on = [github_repository_vulnerability_alerts.repositories]
}

# Require independent review for the public profile without inventing a CI gate.
# Private repositories retain their separately documented policy.
resource "github_repository_ruleset" "profile" {
  name        = "Protect main"
  repository  = github_repository.repositories[".github"].name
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
      dismiss_stale_reviews_on_push     = true
      require_last_push_approval        = true
      required_approving_review_count   = 1
      required_review_thread_resolution = true
    }
  }
}

# Public integration source requires current review and the shared CI gate.
# The opt-in policy check can recognize an authenticated review-quota exception;
# native approval counting cannot express this conditional rule.
resource "github_repository_ruleset" "desloc" {
  name        = "Protect main"
  repository  = github_repository.repositories["ha-desloc"].name
  target      = "branch"
  enforcement = "active"

  dynamic "bypass_actors" {
    for_each = contains(local.review_required_public_software_repositories, "ha-desloc") ? [] : [true]
    content {
      actor_id    = 5
      actor_type  = "RepositoryRole"
      bypass_mode = "always"
    }
  }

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
      dismiss_stale_reviews_on_push     = contains(local.review_required_public_software_repositories, "ha-desloc")
      require_last_push_approval        = contains(local.review_required_public_software_repositories, "ha-desloc") && !local.desloc_quota_review_policy_active
      allowed_merge_methods             = ["squash"]
      required_approving_review_count   = contains(local.review_required_public_software_repositories, "ha-desloc") && !local.desloc_quota_review_policy_active ? 1 : 0
      required_review_thread_resolution = true
    }
    dynamic "required_status_checks" {
      for_each = contains(local.active_public_software_repositories, "ha-desloc") ? [true] : []
      content {
        strict_required_status_checks_policy = true
        required_check {
          context        = "CI gate"
          integration_id = 15368
        }
        dynamic "required_check" {
          for_each = local.desloc_quota_review_policy_active ? [true] : []
          content {
            # The evaluator is a job inside the `review-policy` workflow, so its
            # check is named `review-policy / Evaluate review policy`; requiring
            # the old job name asked for a context nothing produces.
            context        = "review-policy / Evaluate review policy"
            integration_id = 15368
          }
        }
      }
    }
  }
}

# The dashboard card is independently installable through HACS.
resource "github_repository_ruleset" "desloc_card" {
  name        = "Protect main"
  repository  = github_repository.repositories["ha-desloc-card"].name
  target      = "branch"
  enforcement = "active"

  dynamic "bypass_actors" {
    for_each = contains(local.review_required_public_software_repositories, "ha-desloc-card") ? [] : [true]
    content {
      actor_id    = 5
      actor_type  = "RepositoryRole"
      bypass_mode = "always"
    }
  }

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
      dismiss_stale_reviews_on_push     = contains(local.review_required_public_software_repositories, "ha-desloc-card")
      require_last_push_approval        = contains(local.review_required_public_software_repositories, "ha-desloc-card")
      allowed_merge_methods             = ["squash"]
      required_approving_review_count   = contains(local.review_required_public_software_repositories, "ha-desloc-card") ? 1 : 0
      required_review_thread_resolution = true
    }
    dynamic "required_status_checks" {
      for_each = contains(local.active_public_software_repositories, "ha-desloc-card") ? [true] : []
      content {
        strict_required_status_checks_policy = true
        required_check {
          context        = "CI gate"
          integration_id = 15368
        }
      }
    }
  }
}

# Public EchoLocal guides and training tools use the same history protection.
resource "github_repository_ruleset" "echo_dot" {
  name        = "Protect main"
  repository  = github_repository.repositories["ha-echo-dot"].name
  target      = "branch"
  enforcement = "active"

  dynamic "bypass_actors" {
    for_each = contains(local.review_required_public_software_repositories, "ha-echo-dot") ? [] : [true]
    content {
      actor_id    = 5
      actor_type  = "RepositoryRole"
      bypass_mode = "always"
    }
  }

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
      dismiss_stale_reviews_on_push     = contains(local.review_required_public_software_repositories, "ha-echo-dot")
      require_last_push_approval        = contains(local.review_required_public_software_repositories, "ha-echo-dot")
      allowed_merge_methods             = ["squash"]
      required_approving_review_count   = contains(local.review_required_public_software_repositories, "ha-echo-dot") ? 1 : 0
      required_review_thread_resolution = true
    }
    required_status_checks {
      strict_required_status_checks_policy = true
      required_check {
        context        = "CI gate"
        integration_id = 15368
      }
    }
  }
}

# Public Show 5 conversion guides and tools use the same history protection.
resource "github_repository_ruleset" "echo_show_5" {
  name        = "Protect main"
  repository  = github_repository.repositories["ha-echo-show-5"].name
  target      = "branch"
  enforcement = "active"

  dynamic "bypass_actors" {
    for_each = contains(local.review_required_public_software_repositories, "ha-echo-show-5") ? [] : [true]
    content {
      actor_id    = 5
      actor_type  = "RepositoryRole"
      bypass_mode = "always"
    }
  }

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
      dismiss_stale_reviews_on_push     = contains(local.review_required_public_software_repositories, "ha-echo-show-5")
      require_last_push_approval        = contains(local.review_required_public_software_repositories, "ha-echo-show-5")
      allowed_merge_methods             = ["squash"]
      required_approving_review_count   = contains(local.review_required_public_software_repositories, "ha-echo-show-5") ? 1 : 0
      required_review_thread_resolution = true
    }
    required_status_checks {
      strict_required_status_checks_policy = true
      required_check {
        context        = "CI gate"
        integration_id = 15368
      }
    }
  }
}

# Public recovery documentation and tools follow the same PR/history protection.
resource "github_repository_ruleset" "slzb_06_recovery" {
  name        = "Protect main"
  repository  = github_repository.repositories["slzb-06-recovery"].name
  target      = "branch"
  enforcement = "active"

  dynamic "bypass_actors" {
    for_each = contains(local.review_required_public_software_repositories, "slzb-06-recovery") ? [] : [true]
    content {
      actor_id    = 5
      actor_type  = "RepositoryRole"
      bypass_mode = "always"
    }
  }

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
      dismiss_stale_reviews_on_push     = contains(local.review_required_public_software_repositories, "slzb-06-recovery")
      require_last_push_approval        = contains(local.review_required_public_software_repositories, "slzb-06-recovery")
      allowed_merge_methods             = ["squash"]
      required_approving_review_count   = contains(local.review_required_public_software_repositories, "slzb-06-recovery") ? 1 : 0
      required_review_thread_resolution = true
    }
    required_status_checks {
      strict_required_status_checks_policy = true
      required_check {
        context        = "CI gate"
        integration_id = 15368
      }
    }
  }
}

# Public RF gateway source uses the same PR and history protection pattern.
resource "github_repository_ruleset" "rf_airbridge" {
  name        = "Protect main"
  repository  = github_repository.repositories["rf-airbridge"].name
  target      = "branch"
  enforcement = "active"

  dynamic "bypass_actors" {
    for_each = contains(local.review_required_public_software_repositories, "rf-airbridge") ? [] : [true]
    content {
      actor_id    = 5
      actor_type  = "RepositoryRole"
      bypass_mode = "always"
    }
  }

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
      dismiss_stale_reviews_on_push     = contains(local.review_required_public_software_repositories, "rf-airbridge")
      require_last_push_approval        = contains(local.review_required_public_software_repositories, "rf-airbridge")
      allowed_merge_methods             = ["squash"]
      required_approving_review_count   = contains(local.review_required_public_software_repositories, "rf-airbridge") ? 1 : 0
      required_review_thread_resolution = true
    }
    dynamic "required_status_checks" {
      for_each = contains(local.active_public_software_repositories, "rf-airbridge") ? [true] : []
      content {
        strict_required_status_checks_policy = true
        required_check {
          context        = "test"
          integration_id = 15368
        }
        required_check {
          context        = "Compile ESPHome example"
          integration_id = 15368
        }
      }
    }
  }
}
