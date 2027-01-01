---
name: goals-claims-check
version: 1.0.0
description: Check that every claim on a landing page, README, demo, or docs page matches what the product does today, and generate numbers and demo values from the product instead of typing them. Use before publishing or updating public copy, after behaviour changes, or when building a demo or explainer page.
triggers:
  - "check the claims"
  - "is the landing page accurate"
  - "fact-check the readme"
  - "build a demo page"
allowed-tools: [Read, Grep, Bash]
---

# Goals Claims Check Skill

## When to invoke this skill

Use it when public words or a demo must match the product as it is today.

Do not use it to improve how prose is worded. That is `reference-voice`. This
skill checks whether the prose is true.

## Inputs

- the page, README, or demo
- the product: its code, help output, API description, or a running copy

## Outputs

- a claims table with a verdict for each claim
- the edits or removals each verdict needs
- for a demo, a build step that fills the page from the product's own output

## Claims Format

| Claim | Evidence | Verdict | Action |
| --- | --- | --- | --- |
| "Every agent runs in a sandbox" | `config/defaults` sets sandbox off for local runs | Outdated | Reword to what is true |
| "12 connectors" | `list connectors` prints 9 | Outdated | Generate the count |

Verdict is one of: true, outdated, planned, untestable.

## Rules

- List the claims first, one per line. A claim is any sentence a reader could
  test.
- Give each claim evidence: command output, a test, or a file and line. "I
  believe so" is not evidence.
- Remove a planned claim, or label it as planned. A reader cannot tell a plan
  from a feature unless the page says so.
- Generate counts and lists from the product, such as its help output or API
  description. Typed numbers drift as soon as the product changes.
- Fill a demo from the program. Add an export that calls the same code as the
  product, and let a build script place the values in the page. Hand-write
  only labels and captions.
- State plainly on the page what is not real or not built.
- Note in the page source what must be regenerated, and when.
- Replace a slogan with what the thing is and what it does.
- Rerun the check after each change in behaviour.

## Example Workflow

1. Extract the claims.
2. Find evidence for each in the product.
3. Mark each verdict.
4. Edit the page, and generate what can be generated.
5. Record how to rerun the check.

## Acceptance Criteria

The output is acceptable when it:

- lists every testable sentence on the page as a claim
- gives each claim evidence from the product, or marks it untestable
- leaves no planned behaviour described as present
- generates every count and demo value from the product
