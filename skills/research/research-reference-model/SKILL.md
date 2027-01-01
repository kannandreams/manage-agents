---
name: research-reference-model
version: 1.0.0
description: Check a fast or complex implementation against a small, slow, obviously correct one by comparing every output on every code path and driving the number of skipped cases to zero. Use when building a cache, an incremental computation, a query engine, an optimizer, or a rewrite whose answers must equal the old ones.
triggers:
  - "reference implementation"
  - "differential testing"
  - "check the fast path"
  - "compare against the slow version"
allowed-tools: [Read, Write, Bash]
---

# Research Reference Model Skill

## When to invoke this skill

Use it when correctness is hard to see by reading the fast code, and a slow
version that is easy to read can serve as the answer key.

Do not use it to decide which tests a codebase needs overall. That is
`test-strategy`. Do not use it to measure speed. That is
`research-benchmark-comparison`.

## Inputs

- the specification, with its worked examples
- the cases to run: real inputs where possible

## Outputs

- a reference implementation that recomputes everything from scratch
- a checker that runs both implementations and compares them
- a report of differences and of skipped cases

## Rules

- Write the reference to be read, not to be fast. It recomputes from scratch
  and keeps no cache.
- Make the reference reproduce the specification's worked examples. Where they
  disagree, change the specification or the code and record which. Never
  patch over the difference.
- Write the real implementation separately. Share input types only, never
  logic. Shared logic shares its bugs.
- Compare every output, metadata included, at every step and through every
  path: bulk, single, and cached.
- Count the skipped cases, report the count, and drive it to zero. A skipped
  answer is an answer nobody checked.
- Plant a deliberate difference and confirm the checker reports it. Keep that
  as a test. A checker that always says "no differences" proves nothing.
- Build the checker before the fast path it protects.

## Example Workflow

1. Write the reference and run the specification's examples through it.
2. Write the checker and its planted-difference test.
3. Build the real implementation.
4. Run the checker on every path.
5. Fix differences, then reduce the skipped count to zero.

## Acceptance Criteria

The output is acceptable when it:

- has a reference that shares no logic with the real implementation
- reproduces every worked example in the specification
- includes a test where a planted difference is reported
- compares every path the real implementation offers
- reports a skipped count, and the count is zero or each skip has a reason
