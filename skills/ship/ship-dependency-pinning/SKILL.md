---
name: ship-dependency-pinning
version: 1.0.0
description: Pin dependencies, base images, and vendored code to exact versions, try the newest on a schedule in a job that cannot write to the repository, and move each pin in its own pull request. Use when adding a dependency or a vendored copy, setting up upgrade automation, or after an upgrade arrived unasked and broke something.
triggers:
  - "pin the dependency"
  - "vendor this repo"
  - "automate dependency upgrades"
  - "an upgrade broke the build"
allowed-tools: [Read, Write, Bash]
---

# Ship Dependency Pinning Skill

## When to invoke this skill

Use it when a project depends on outside code that changes on its own
schedule: packages, base images, command-line tools, or another repository.

Do not use it to read another system's generated files as an integration
point. That is `artifact-driven-integration`. Do not use it to review
dependencies for known vulnerabilities. That is `appsec-review`.

## Inputs

- the dependencies and how each is fetched today
- the end-to-end behaviour that depends on them

## Outputs

- exact pins for every dependency
- for a vendored copy, a script that copies it in and records its source
- a scheduled job that tries the newest versions
- one tracking issue that a second job keeps current

## Rules

- Pin an exact version or a full commit id. Never pin a branch or a floating
  tag.
- Copy vendored code in with a script that records the source commit and
  checksums. Never edit the copy by hand.
- Run the scheduled try-newest job with no write access and no secrets. That
  job runs new outside code.
- In that job, run real end-to-end behaviour, not only the build. A new
  version that compiles can still act differently.
- Treat a deprecated package as an error. A deprecated package gets no new
  versions, so it looks up to date forever.
- Let a separate job with write access keep one issue current. A person takes
  the upgrade.
- Move a pin in its own pull request, so a failure points at the upgrade.
- For an urgent fix when upstream has moved far ahead, branch from the old
  pin and take only the fix. Jumping to the newest version brings every
  breaking change along with the fix.

## Example Workflow

1. List the dependencies and pin each exactly.
2. Write the vendoring script where code is copied in.
3. Add the scheduled job with no write access.
4. Add the job that updates the tracking issue.
5. Take each upgrade as its own pull request.

## Acceptance Criteria

The output is acceptable when it:

- pins every dependency to an exact version or commit id
- records the source commit and checksums of each vendored copy
- tries the newest versions in a job with no write access and no secrets
- fails on a deprecated package
- moves each pin in a pull request of its own
