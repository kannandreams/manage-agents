---
name: goals-first-run-walkthrough
version: 1.0.0
description: Test what a brand-new user meets on a clean machine by scripting the whole first run, from install to first result, and turning every pause, unclear line, and dead end into a finding. Use when preparing a release of an installable tool, when setup only works on the developer's machine, or when a first-time user reports getting stuck.
triggers:
  - "first run test"
  - "test the install"
  - "onboarding walkthrough"
  - "works on my machine"
allowed-tools: [Read, Write, Bash]
---

# Goals First Run Walkthrough Skill

## When to invoke this skill

Use it to measure the first experience of an installable tool, from the
install command to the first useful result.

Do not use it to decide which tests a codebase needs at which layer. That is
`test-strategy`.

## Inputs

- the install instructions exactly as published
- the first result a new user is meant to reach
- a time budget, such as two minutes

## Outputs

- a script that runs the whole first-run path
- a findings table
- a CI job that runs the script

## Findings Format

| Step | What the user saw | Problem | Fix |
| --- | --- | --- | --- |
| Start | No output for 40 seconds | Looks frozen | Print progress while images download |
| Start | "database failed" | No next step given | Say what to run, and test that command |

## Rules

- Run on a clean machine or a throwaway container. A developer machine already
  has the dependencies, credentials, and caches a new user lacks.
- Script the wrong turns too: the wrong folder, a missing dependency, no
  network, and a second run after a failure.
- Drive a real terminal, not piped input. Prompts and progress output behave
  differently when no terminal is attached.
- Use stand-ins for paid services so the script runs in CI at no cost.
- Test the built package, not the source tree. Files missing from the package
  only fail for users.
- Assert that no secret is printed or written to disk.
- Fail the run when it exceeds the time budget.
- Treat every pause of more than a few seconds with no output as a finding.
- Every error message says what to do next. Run the command it suggests and
  confirm that it works.
- Before a release, repeat the walkthrough by hand on a second machine.

## Example Workflow

1. Copy the published install instructions into a script.
2. Add the wrong turns.
3. Run it in a fresh container with a terminal attached.
4. Record each pause, unclear line, and dead end in the findings table.
5. Fix the findings, then rerun.
6. Add the script to CI.

## Acceptance Criteria

The output is acceptable when it:

- runs from the published instructions on a machine with nothing installed
- covers at least one wrong turn and one rerun after failure
- fails when the time budget is exceeded
- asserts that no secret reaches the screen or the disk
- leaves every error message with a next step that was run and works
