---
name: research-feasibility-trial
version: 1.0.0
description: Test the riskiest assumption behind a design with throwaway code before building on it, with pass and fail checks written first and every round kept. Use when a design depends on something unproven, such as a vendor feature, a platform limit, or a capacity claim, or when asked "will this actually work".
triggers:
  - "feasibility trial"
  - "spike this"
  - "will this actually work"
  - "prove the assumption"
allowed-tools: [Read, Write, Bash]
---

# Research Feasibility Trial Skill

## When to invoke this skill

Use it when a design rests on one thing nobody has seen work, and finding out
later would waste the build.

Do not use it to compare two implementations that both work. That is
`research-benchmark-comparison`.

## Inputs

- the design and the assumption it rests on
- what a pass and a fail would look like
- for paid services, the owner's go-ahead and a spending limit

## Outputs

- a trial folder, such as `bench/<name>/`, holding the scripts, every round's
  output, and a README that indexes the rounds
- a verdict in the design document, with what was not tested

## Round Index Format

| Round | Date | Commit | Settings | Cost | Result | Kept or set aside |
| --- | --- | --- | --- | --- | --- | --- |
| 1 | 2026-03-02 | `a1b2c3d` | Local stand-in | 0 | Pass | Set aside: tested the script only |
| 2 | 2026-03-02 | `a1b2c3d` | Real service, one region | 0.40 | Fail on check 3 | Kept |

## Rules

- Write the checks before the code, and mark the ones that cannot be waived.
- Keep the trial code in its own folder. The product never imports it.
- Rehearse locally at no cost, then run once for real. A local pass tests the
  scripts. Only the real run tests the vendor.
- Break the setup on purpose for each check and confirm the check fails. Early
  passes and early failures are often mistakes in the checks themselves.
- Keep every round, including the ones set aside, with the reason.
- Scripts read servers and keys from the environment. Nothing secret is saved
  with the results.
- On a paid cloud account, use a dedicated login and one region, and label
  everything created. List the account before starting. Afterwards, delete
  only what the trial made, then compare with the first list. Providers create
  some resources on their own, and a teardown that follows the script misses
  them.
- Record the verdict and what was not tested in the design document.

## Example Workflow

1. Write the assumption and the checks.
2. Build the smallest script that exercises it.
3. Rehearse locally.
4. Break each check on purpose.
5. Run once for real and save the output.
6. Clean up and compare with the starting list.
7. Write the verdict.

## Acceptance Criteria

The output is acceptable when it:

- shows checks written before the first round
- shows each check failing on a setup broken on purpose
- keeps every round with its date, commit, settings, and cost
- states whether the real system or a stand-in was tested
- leaves no resource behind on a paid account
