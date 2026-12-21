#!/usr/bin/env python3
"""Check the public closed-build policy independently of cached provider state."""

import json
import os
import sys
import time
import urllib.error
import urllib.request

BASE_URL = "https://api.github.com/repos/ha-homelab/home-studio/environments/closed-build"
MAX_BYTES = 65536
READ_ATTEMPTS = 5
RETRY_SECONDS = 5
# An edge answer is a statement about the read, never about the policy.
RETRYABLE_STATUSES = frozenset({429, 500, 502, 503, 504})
# The anonymous budget is per egress address, and a hosted runner pool shares
# its addresses with everything else leaving from them.
RATE_LIMIT_STATUSES = frozenset({403, 429})


def answer(error):
    """Name what the API answered, so a red run is diagnosable from its own log."""
    if isinstance(error, urllib.error.HTTPError):
        return "HTTP %s %s" % (error.code, error.reason)
    return str(getattr(error, "reason", error) or error)


def read_metadata_once(suffix, token=None):
    headers = {"Accept": "application/vnd.github+json",
               "User-Agent": "closed-build-policy-check"}
    if token:
        headers["Authorization"] = "Bearer " + token
    request = urllib.request.Request(BASE_URL + suffix, headers=headers)
    # The first read is anonymous: no token, and never an environment secret endpoint.
    with urllib.request.urlopen(request, timeout=20) as response:
        raw = response.read(MAX_BYTES + 1)
    if len(raw) > MAX_BYTES:
        raise ValueError("Public environment metadata exceeds its bound")
    return json.loads(raw)


def read_with_retry(suffix, token=None):
    attempt = 0
    while True:
        attempt += 1
        try:
            return read_metadata_once(suffix, token)
        except urllib.error.HTTPError as error:
            if error.code not in RETRYABLE_STATUSES:
                raise
            last = error
        except urllib.error.URLError as error:
            last = error
        if attempt >= READ_ATTEMPTS:
            raise last
        print("read %s answered %s; retrying in %ss (%d/%d)"
              % (suffix or "/", answer(last), RETRY_SECONDS, attempt, READ_ATTEMPTS))
        time.sleep(RETRY_SECONDS)


def read_public_metadata(suffix=""):
    """Read the public metadata, anonymously first.

    The posture this check proves is the one an anonymous reader sees, so the
    first read carries no credential. A shared runner's egress address can have
    spent the anonymous hourly budget, which reads as a refusal rather than as a
    finding, so a throttled read is repeated once with the job's token: the same
    public document, read within a budget that belongs to this job.
    """
    try:
        return read_with_retry(suffix)
    except urllib.error.HTTPError as error:
        token = os.environ.get("GH_TOKEN") or os.environ.get("GITHUB_TOKEN")
        if error.code not in RATE_LIMIT_STATUSES or not token:
            raise
        print("anonymous read %s answered %s; rereading it with the job token"
              % (suffix or "/", answer(error)))
        return read_with_retry(suffix, token)


def validate_policy(environment, branches):
    if (environment.get("id") != 24760603930 or environment.get("name") != "closed-build"
            or environment.get("can_admins_bypass") is not False
            or environment.get("deployment_branch_policy") != {
                "protected_branches": False, "custom_branch_policies": True}):
        raise ValueError("Closed-build environment identity or branch policy differs")
    reviewers = [rule for rule in environment.get("protection_rules", [])
                 if rule.get("type") == "required_reviewers"]
    if len(reviewers) != 1 or reviewers[0].get("prevent_self_review") is not False:
        raise ValueError("Closed-build required-reviewer policy differs")
    people = reviewers[0].get("reviewers", [])
    if (len(people) != 1 or people[0].get("type") != "User"
            or people[0].get("reviewer", {}).get("id") != 272257197
            or people[0].get("reviewer", {}).get("login") != "4alvit"):
        raise ValueError("Closed-build requires the exact configured reviewer")
    policies = branches.get("branch_policies", [])
    if (branches.get("total_count") != 1 or len(policies) != 1
            or policies[0].get("id") != 63640560 or policies[0].get("name") != "main"
            or policies[0].get("type") != "branch"):
        raise ValueError("Closed-build requires its exact main-only deployment policy")


def main():
    try:
        validate_policy(read_public_metadata(), read_public_metadata("/deployment-branch-policies"))
    except urllib.error.HTTPError as error:
        if error.code == 404:
            sys.exit("Closed-build live policy verification failed: the public environment or its branch "
                     "policies are gone (HTTP 404).")
        sys.exit("Closed-build live policy unreadable: %s. The read failed; the policy was not compared."
                 % answer(error))
    except urllib.error.URLError as error:
        sys.exit("Closed-build live policy unreadable: %s. The read failed; the policy was not compared."
                 % answer(error))
    except ValueError as error:
        sys.exit("Closed-build live policy verification failed: %s; inspect public environment metadata."
                 % error)
    print("Closed-build live reviewer and main-only policy verified.")


if __name__ == "__main__":
    main()
