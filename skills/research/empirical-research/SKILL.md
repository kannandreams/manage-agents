---
name: empirical-research
version: 1.0.0
description: Research a new ask or idea by checking it against the project's principles and goals, naming the assumption it rests on, and choosing an experiment that could prove it wrong before anything is built. Use when a new feature, tool, technology, or claim is proposed, or when asked "would this work" or "is this worth doing".
triggers:
  - "research this idea"
  - "would this work"
  - "is this worth doing"
  - "evaluate this proposal"
allowed-tools: [Read, Grep, Glob]
---

# Empirical Research Skill

## When to invoke this skill

Use it when a new ask arrives and nobody yet knows whether it will work or
whether it fits the project.

Do not use it when the project's standing rules already settle the question
with no experiment. That is `design-principles`. Do not use it to judge the
quality of a model's output. That is `llm-eval-design`.

## Inputs

- the ask, in the asker's words
- the project's principles and goals, when written down
- what already exists: code, earlier decisions, earlier trials

## Outputs

- the ask restated in one sentence, with who it is for
- the principles and goals it serves or breaks
- the riskiest assumption
- the chosen method, with pass and fail checks written before it runs
- a verdict: go, change, or stop, with what was not tested

## Choosing A Method

| Question | Skill |
| --- | --- |
| Will the risky part work at all? | [research-feasibility-trial](../research-feasibility-trial/SKILL.md) |
| Is the new one faster or cheaper than what exists? | [research-benchmark-comparison](../research-benchmark-comparison/SKILL.md) |
| Does it hold against a paid or outside service? | [research-stand-in-testing](../research-stand-in-testing/SKILL.md) |
| Is the fast or complex version correct? | [research-reference-model](../research-reference-model/SKILL.md) |
| Is the core general enough? | [research-generality-test](../research-generality-test/SKILL.md) |
| It passed. How is it built? | [research-design-rfc](../research-design-rfc/SKILL.md) |

## Rules

- Check the ask against `design-principles` and `project-goals` before any
  experiment. An ask that breaks a principle stops there unless the owner
  waives the principle.
- Look for what already exists before researching. Search the code, the
  decisions, and the earlier trials.
- Name the riskiest assumption: the one that makes the ask pointless if it is
  false. Test that one first.
- Write the pass and fail checks before running anything. Checks written
  afterwards fit the result.
- Prove each check can fail. Break the setup on purpose and watch the check
  report it.
- Keep every result in the repository, including failed rounds and rounds set
  aside, each with its reason.
- A local pass tests your scripts, not the outside system. Say which of the
  two was tested.
- Report what was not tested.
- The verdict belongs to the owner when it commits money or cannot be undone.

## Example Workflow

1. Restate the ask in one sentence.
2. Mark the principles and goals it serves and breaks.
3. Search for existing work on it.
4. Name the riskiest assumption.
5. Choose the method from the table and write its checks.
6. Run it through the focused skill.
7. Report the verdict and what was not tested.

## Acceptance Criteria

The output is acceptable when it:

- names the principles and goals the ask touches
- names one riskiest assumption
- shows pass and fail checks dated before the results
- records every round, including failures
- ends with go, change, or stop, and a list of what was not tested
