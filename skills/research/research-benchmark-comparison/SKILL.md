---
name: research-benchmark-comparison
version: 1.0.0
description: Compare two implementations, languages, or tools so the numbers can be trusted and reproduced, with identical output required before timing, a fair control, and raw samples kept. Use when asked whether one option is faster or cheaper than another, before a rewrite or migration justified by speed, or when writing up benchmark results.
triggers:
  - "benchmark this"
  - "is it faster"
  - "compare performance"
  - "should we rewrite for speed"
allowed-tools: [Read, Write, Bash]
---

# Research Benchmark Comparison Skill

## When to invoke this skill

Use it when a decision will rest on a measured difference between two working
options.

Do not use it to find out whether something works at all. That is
`research-feasibility-trial`. Do not use it to score the quality of model
output. That is `llm-eval-design`.

## Inputs

- the existing implementation, at a pinned commit
- the candidate
- a workload that resembles real use

## Outputs

- scripts that build, check, and time both options
- a results folder for each run, holding raw samples, machine details,
  hashes, and logs, failed attempts included
- a write-up with medians, what was and was not measured, and a
  recommendation

## Rules

- Pin the source commit and the toolchain versions, and record the machine.
- Use the existing implementation as the answer key. The candidate must
  produce identical output on every case before any timing, and again after.
  A faster wrong answer is not a result.
- Add a control: the existing implementation with the same algorithm change,
  written by hand. A new language can look many times faster until a small fix
  to the old code matches it.
- Run one warm-up, then at least five samples, rotating the order of the
  options between samples. Report medians.
- Make the script fail when a group has fewer than five samples, so a partial
  run cannot be reported.
- State what the timer includes and excludes: startup, parsing, file access.
- Save the raw samples in the repository, not only the summary.
- State what was not measured and where the comparison is unfair.
- Do not present as a finding something that follows from prices or
  arithmetic alone.
- End with a recommendation that names the cheapest change giving most of the
  gain.

## Example Workflow

1. Pin both options and write the correctness check.
2. Write the control.
3. Run the check, then the timed samples, then the check again.
4. Compute medians from the saved samples.
5. Write what was measured, what was not, and the recommendation.

## Acceptance Criteria

The output is acceptable when it:

- shows both options producing identical output before timing
- includes a hand-optimized control of the existing implementation
- reports medians of at least five samples taken in rotated order
- keeps raw samples, versions, and machine details in the repository
- says what the numbers cannot predict
