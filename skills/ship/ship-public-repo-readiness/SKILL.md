---
name: ship-public-repo-readiness
version: 1.0.0
description: Check a private repository before it is made public, covering private names and emails in files and history, licence and security files, and the order of launch-day steps. Use when open-sourcing a project, preparing a repository to go public, or asked "is this repo safe to publish".
triggers:
  - "open source this repo"
  - "make the repo public"
  - "is this repo safe to publish"
  - "going public checklist"
allowed-tools: [Read, Grep, Bash]
---

# Ship Public Repo Readiness Skill

## When to invoke this skill

Use it before a private repository's visibility changes, while problems can
still be fixed out of sight.

Do not use it to review code for vulnerabilities. That is `appsec-review`.

## Inputs

- the repository, with its full history
- the names that must not appear: customers, internal projects, people
- the intended licence

## Outputs

- a findings list from files and history
- a decision on history: clean it, or start a new repository
- the project files a public repository needs
- an ordered list of launch-day steps for the owner

## Rules

- Scan the full history, not only the current files. A name removed last
  month is still in the commits.
- Scan for private names, customer names, personal emails, internal host
  names, and secrets.
- Decide whether to clean the history or start a new repository from a clean
  tree, and record the choice. Rewriting history breaks every existing clone.
- Block private names from returning with a commit hook and a CI check. Keep
  the list of blocked names where the public cannot read it.
- Add a licence, a third-party licence list generated from dependency data, a
  security policy, and a contribution guide.
- Check that every dataset and asset carries a licence that allows the use.
- Prepare everything in private, so that launch day is only switches.
- The owner changes the visibility. List the steps and stop. "Ready" is a
  status, not an instruction to publish.
- Treat going public as a step that cannot be undone. Making the repository
  private again loses its stars and breaks the install links already shared.
- After the change, follow the install instructions from a machine with no
  credentials.

## Example Workflow

1. Scan files and history, and list the findings.
2. Choose between cleaning history and a new repository.
3. Add the hook, the CI check, and the project files.
4. Write the launch-day steps in order.
5. Hand the steps to the owner.
6. After the owner changes visibility, test the install as an outsider.

## Acceptance Criteria

The output is acceptable when it:

- shows a scan of the full history, with its findings
- records the history decision and its reason
- includes a licence, third-party licences, and a security policy
- has a check that stops a blocked name from being committed again
- leaves the visibility change to the owner
