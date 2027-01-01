---
name: project-goals
version: 1.0.0
description: Define how a project and each of its subsystems measure success, as a short list of checkable goals with a measure, a current value, and a target. Use when starting a project, when asked "how do we know this is working", or when work is planned with no way to tell that it succeeded.
triggers:
  - "project goals"
  - "how do we measure success"
  - "how do we know this is working"
  - "define success criteria"
allowed-tools: [Read, Write]
---

# Project Goals Skill

## When to invoke this skill

Use it to write down what success means for a whole project and for each of
its parts, in a form that can be checked.

Do not use it to plan scope, owners, and risks for a phase of work. That is
`project-milestone`.

## Inputs

- what the project is for, and who uses it
- the subsystems, by name
- any numbers already measured

## Outputs

- a goals file, such as `docs/goals.md`, holding one table for the project and
  one for each subsystem
- a short list of what is not a goal

## Goal Format

| Goal | Measure | How it is checked | Now | Target |
| --- | --- | --- | --- | --- |
| A new user reaches a first result quickly | Minutes from install to first result | First-run script in CI | 6 | 2 |
| Every answer is checked | Answers the checker skipped | Checker report | 428 | 0 |

## Rules

- Every goal has a measure a script or a person can read as a number or as yes
  or no. "Fast setup" is a wish. "Two minutes from install to first result" is
  a goal.
- Record the current value when the goal is written. A target with no starting
  point cannot show progress.
- Prefer a count that must reach zero, such as skipped cases or unchecked
  claims, over a percentage. Zero leaves nothing to argue about.
- Write at least one goal from the user's side: what a new user can do, and
  how soon.
- Keep three to seven goals for the project and one to three for each
  subsystem. A longer list stops being read.
- Do not write a date as a goal. A date says when, not whether it worked.
- Say what is not a goal, so a later request can be turned down by pointing at
  the file.

## Focused Skills

| Need | Skill |
| --- | --- |
| A checkable finish line for each step of a plan | [goals-done-when](../goals-done-when/SKILL.md) |
| A measured first experience for a new user | [goals-first-run-walkthrough](../goals-first-run-walkthrough/SKILL.md) |
| Public claims that match the product | [goals-claims-check](../goals-claims-check/SKILL.md) |

## Example Workflow

1. Write the project's purpose in one sentence.
2. List the subsystems.
3. Draft the goals, each with a measure and how it is checked.
4. Measure the current value of each, or mark it as not yet measured.
5. Write the non-goals.
6. Review the file when a stage of work ends.

## Acceptance Criteria

The output is acceptable when it:

- gives every goal a measure, a way to check it, a current value, and a target
- includes a user-side goal
- contains no date used as a goal
- lists at least one non-goal
