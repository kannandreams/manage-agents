---
name: no-comments
version: 1.0.0
description: Audit the code comments in a diff or a set of files, delete the ones that narrate or excuse the code, and fix the workaround code they were covering for. Use when asked to remove comments, clean up comments, audit comments, or strip generated narration from a change before review.
triggers:
  - "remove the comments"
  - "clean up the comments"
  - "audit the comments"
  - "no comments"
  - "strip the narration from this diff"
allowed-tools: [Read, Edit, Grep, Glob, Bash]
---

# No Comments Skill

## When to invoke this skill

Use it when a change or a set of files carries comments that restate the code,
narrate the edit, or apologise for a workaround, and someone wants them gone
along with the problem they point at.

Do not use it to review a change for bugs. That is
`skills/github/change-review/SKILL.md`. Do not use it to write or revise
documentation. That is `skills/writing/reference-voice/SKILL.md`.

## Inputs

- the scope: the files or diff the user named. With none named, the diff of
  the current branch against its base branch, `main` by default, including
  uncommitted changes
- a clean starting point: `git status` shows what was already modified, so the
  audit's own edits can be told apart and reverted
- [`reviewer-brief.md`](reviewer-brief.md), the brief for the audit pass

## Outputs

- comments deleted inside the scope, and nothing deleted outside it
- the code fixes that the deleted comments called for
- for each constraint comment, an enforcement offer and the user's answer
- a report in the format below

## Rules

- Run the audit as a separate pass from the fixes. Give the brief and the
  scope to a subagent that has none of the current context, because the
  author of a workaround is the worst judge of its comment. In a runtime with
  no subagents, do the audit yourself first and finish it before any fix.
- The audit pass edits comments only. Check its diff before accepting it, and
  revert any line that changes code or sits outside the scope.
- Keep a comment only when it is on the keep list below and the claim is
  proven. An unproven claim is deleted, however strongly it is worded.
- A comment that explains surprising behaviour in code this repository owns
  is deleted, and the symbol is flagged. The fix is a rename, an extraction,
  or a type that makes the behaviour plain, so the code stops needing prose.
- Treat `IMPORTANT`, `do not remove`, and `fine for now` as claims to test.
  Trace the named symbol and its callers with `Grep`, and read `git log` for
  the line, before keeping or deleting on their word.
- A lint or type suppression (`eslint-disable`, `@ts-ignore`, `# type: ignore`,
  `# noqa`) that silences a correctness or safety rule is flagged, and the
  fix is to the code it hides. Look up the rule before judging it.
- Fix the root cause with the smallest change that stays inside the scope.
  When the root cause is outside the scope, make the smallest fix inside it
  and report the rest as open. Do not add a guard that hides the symptom.
- A constraint comment (`do not remove`, `do not change wording`, `talk to X
  before changing`) records a rule that nothing enforces. Offer the cheapest
  enforcement in scope: a type, a runtime check, a test, or a lint rule. Wait
  for the user's answer before adding it. If the user accepts, add it and
  delete the comment. If the user declines, leave the comment and report the
  constraint as unenforced.
- Reject a flawed audit once: revert it, name the flaw, and run it again. If
  the second audit has the same flaw, stop and report it.

## Keep List

| Keep | Condition |
| --- | --- |
| Licence and legal headers | Always |
| Behaviour forced from outside | A dependency, platform, vendor, or protocol this repository cannot change, and the behaviour is real on a live path today |
| Public API doc comments | They define the contract a caller relies on |
| Issue or RFC links | They explain a constraint the code cannot express |
| Formatter directives | Such as `// prettier-ignore` |
| Lint suppressions | Only when the rule is style-only or known to be faulty |

## Example Workflow

1. Record the scope and run `git status` and `git diff --stat <base>...HEAD`.
2. Start a subagent with `reviewer-brief.md` and the scope. Ask for the report
   format the brief defines.
3. Read the subagent's diff. Revert lines that touch code or leave the scope.
4. Check each kept comment against the keep list, and each flagged symbol
   against the code.
5. Apply the trivial fixes: delete a dead path, drop an unused parameter, call
   the real API in place of the workaround.
6. For a fix that changes a shape, write the intended shape in two or three
   lines first, then make the smallest change that reaches it.
7. List the constraint comments, make the enforcement offers, and wait.
8. Run the project's tests and linters, then write the report.

## Report Format

```text
Scope: <files or diff range>
Deleted: <count> comments
Kept: <count>, each with the keep-list row that covers it
Fixed: <symbol>: <what changed>
Enforced: <constraint> by <type | check | test | lint rule>
Unenforced: <constraint>: <why>
Open: <work outside the scope, or an audit that failed twice>
```

## Acceptance Criteria

The run is acceptable when:

- `git diff` shows no change outside the scope
- every remaining comment in the scope matches a keep-list row
- every flagged symbol is either fixed or listed under `Open`
- no enforcement was added without the user's answer
- the project's tests and linters pass, or the failures are reported
- the report lists counts for deleted and kept comments

This skill adapts the idea of the `no-comments` skill in
[pstack](https://github.com/cursor/plugins/tree/main/pstack) (MIT). It names
no runtime-specific tools, so it runs the same in Claude Code and Codex.
