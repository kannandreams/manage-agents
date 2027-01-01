---
name: research-design-rfc
version: 1.0.0
description: Write a design proposal (RFC) that an owner can approve without being an expert and that is built one small step at a time, with alternatives, open questions, and a check for each step. Use when a feature needs a design before code, when asked for an RFC, a design doc, or a proposal, or when a change spans several pull requests.
triggers:
  - "write an rfc"
  - "design doc"
  - "design proposal"
  - "propose a design for"
allowed-tools: [Read, Write, Grep]
---

# Research Design RFC Skill

## When to invoke this skill

Use it when work is still open to argument and needs a written design that
someone will approve and someone will build.

Do not use it to record one decision that is already made. That is
`architecture-decision-record`. Do not use it to define a single service's
boundary and interfaces. That is `service-design`.

## Inputs

- the problem, and one concrete example of it
- what exists today
- the options considered so far
- the results of any trial already run

## Outputs

- one RFC file in the project's proposals folder, numbered and titled

## RFC Sections

| Section | Holds |
| --- | --- |
| Status | Draft, Accepted, Implemented, or Withdrawn |
| Summary | What is proposed, in plain words, with a glossary for new terms |
| The problem, in one example | One situation a reader can picture |
| What exists and what is missing | A table of both |
| Design | Interfaces, data formats, sequences, and failure modes |
| Decisions | Numbered D1, D2, each with what was chosen, why, and what was turned down |
| What could go wrong | Each risk and what limits it |
| Not included | What the proposal leaves out on purpose |
| Steps | One pull request per step, each with a "finished when" check |
| Open questions | Each with a recommendation |
| What the build found | Filled in afterwards: what the design got wrong |

## Rules

- Open with the problem as one example. A reader who cannot picture the
  problem cannot judge the design.
- Number the decisions, so later work can cite D3 instead of retelling it.
- Give every open question a recommendation. Record the owner's answers and
  remove the section when the RFC is accepted.
- Plan one pull request per step. Each step leaves the main branch working and
  has a "finished when" check.
- Run the riskiest step end to end before building the rest. A feature built
  and merged before it was ever run once can be removed the same day.
- Keep the status true. Change it in the same pull request as the step that
  changes it.
- Keep a withdrawn part in the document, marked withdrawn, with the reason.
  The next person to have the idea needs to find it.
- After the build, write what the design got wrong.
- Leave out dates and durations. Order the steps.

## Example Workflow

1. Write the problem example and the table of what exists.
2. Write the design and number its decisions.
3. List the risks and what is not included.
4. Split the work into steps with checks.
5. Write the open questions with recommendations, and ask the owner.
6. Record the answers, set the status to Accepted, and build step by step.
7. Fill in what the build found.

## Acceptance Criteria

The output is acceptable when it:

- opens with one concrete example of the problem
- numbers every decision and records what was turned down
- gives every open question a recommendation
- gives every step a "finished when" check
- carries a status that matches the state of the code
