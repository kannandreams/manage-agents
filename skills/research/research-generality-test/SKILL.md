---
name: research-generality-test
version: 1.0.0
description: Prove that a core abstraction, plugin system, SDK, or language is general by building two deliberately different use cases on it and logging every place it strains. Use when a design claims to fit any domain, before freezing a public interface, or when a core keeps growing special cases.
triggers:
  - "is this general enough"
  - "test the abstraction"
  - "before we freeze the api"
  - "too many special cases"
allowed-tools: [Read, Write, Bash]
---

# Research Generality Test Skill

## When to invoke this skill

Use it when a core is meant to serve many uses and has so far been shaped by
one.

Do not use it to define one service's responsibility and interfaces. That is
`service-design`.

## Inputs

- the core and the claim made for it
- two candidate use cases

## Outputs

- both use cases built on the core, in a folder outside it
- a strain log
- a recommendation to freeze the interface or change it first

## Strain Log Format

| # | Case | What strained | Kind | Status | Note |
| --- | --- | --- | --- | --- | --- |
| 7 | Scheduling | No way to say "until cancelled" | Impossible | Closed | Added open-ended ranges, used by both cases |
| 8 | Billing | Rule reads as the opposite of what it does | Misleading | Open | |

Kind is one of: impossible, awkward, misleading, needed a core change.

## Rules

- Pick two use cases that differ on purpose: different data shapes and
  different users. Two similar cases confirm the design's habits.
- Write the hardest example of each case first. Easy examples fit any core.
- Keep use-case code outside the core. The core builds and passes its tests
  with that folder deleted.
- Admit a construct to the core only when both cases use it.
- Log every strain: anything impossible, awkward, misleading, or needing a
  core change. Close an entry with a note. Never delete one.
- Gate the freeze on the log. The owner reads the open entries before the
  interface is fixed.
- One author writing the definitions, the expected answers, and the code is
  not an independent check. Get an outside reader before the freeze.

## Example Workflow

1. Choose the two cases and write the hardest example of each.
2. Build both outside the core, logging each strain as it happens.
3. Delete the use-case folder and confirm the core still builds and passes.
4. Review the open entries with the owner.
5. Recommend freezing or changing the interface.

## Acceptance Criteria

The output is acceptable when it:

- builds two use cases that differ in data shape and users
- shows the core building and passing with the use cases removed
- contains no core construct used by only one case
- keeps every strain entry, open or closed
- states whether an outside reader has reviewed it
