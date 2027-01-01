---
name: explanation-voice
version: 1.0.0
description: Write or edit prose that teaches an idea to a reader meeting it for the first time, by starting from a concrete situation, using full connected sentences, and answering the question the reader will have where they would ask it. Use when writing a concept page, a getting-started guide, a design explanation, a comparison with another tool, or a reply that explains a decision, or when a reader says a text is too terse or needs more context.
triggers:
  - "explain this"
  - "write a guide"
  - "concept page"
  - "explain the design"
  - "too terse"
  - "needs more context"
allowed-tools: [Read, Write, Edit, Bash]
---

# Explanation Voice Skill

## When to invoke this skill

Use it for prose that has to make a new reader understand an idea on the
first read: concept pages, getting-started guides, design explanations,
comparisons, and replies that explain a decision.

Do not use it for prose a reader looks things up in, such as settings,
command lists, release notes, and UI strings. That is `reference-voice`.

Choose by the reader, not by the file type.

| The reader | Voice |
| --- | --- |
| Knows the idea and is looking something up | `reference-voice` |
| Is meeting the idea for the first time | `explanation-voice` |

One file can hold both. A README's introduction explains, and its options
table is reference.

## Inputs

- the idea, and the facts the text has to carry
- who the reader is and what they already know
- one running example, taken from the neighbouring pages when they have one
- the project's glossary and common-questions page, when it keeps them

## Outputs

- prose a new reader understands without asking a follow-up question
- every fact from the draft, exact
- new terms added to the glossary, and new questions to the common-questions
  page, when the project keeps them
- an em dash count of zero

## Order Of A Point

1. The situation: one concrete case.
2. The question it raises.
3. What happens, or what was decided.
4. Why.

Compressed:

> A missing due date gives `unknown`. The result records what was missing. A
> count that includes one is also `unknown`.

Explained:

> Suppose invoice 88 has no due date yet. If you ask whether it is overdue,
> there is no honest yes or no to give, so the answer is `unknown`, and the
> result notes that the due date was the missing piece. The same holds when
> you count overdue invoices. A count that includes invoice 88 is also
> `unknown`, because a smaller number would hide an invoice nobody could
> judge.

## Rules

- Open each point with a concrete situation, then follow the order above. A
  compressed statement assumes the reader already holds the context.
- Reuse one running example through the page. A new example for each point
  makes the reader start again.
- Write connected sentences. Three clipped sentences in a row leave the
  reader to work out how they relate.
- Say what a term is for before naming it, and explain it the first time a
  page uses it.
- Talk to the reader as "you". Begin with what they can do and why it helps
  them, then give the details.
- Say what is possible and how to do it. When a limit matters, state it
  calmly, with the reason and what to do instead.
- Invite where the reader has a choice: "You can set a budget". Keep firm
  wording for safety rules, and give the reason.
- Answer the question a new reader will have, at the point where they would
  ask it, such as "is this not what a message queue already does?". Take the
  question from a real reader or a real review. An objection invented so the
  text can knock it down is still essay voice.
- When comparing with another tool, say what that tool is and what it does
  well, run the same example through it, and say what is given up in
  exchange.
- Use headings that say what the reader gets.
- Keep every fact exact: defaults, limits, names, and code.
- Length is welcome when it is context. Words that carry none still go: no em
  dashes, no "X, not Y" contrast where nobody proposed Y, no sentence about
  the text itself, and no hype words such as "seamless" or "simply".

## Checks

Run all four before committing prose.

1. First-read test. Read the text as someone new to the idea, and list every
   question they would have to ask. Each question is a gap to close.
2. Term test. Every term is explained where the page first uses it.
3. Fact test. Every fact in the draft is still present and exact.
4. Count. The em dash count is zero.

```sh
python3 -c "import pathlib; print(pathlib.Path('FILE').read_text().count(chr(8212)))"
```

## Acceptance Criteria

The prose is acceptable when it:

- opens each point with a concrete situation
- reuses one running example
- explains every term at first use
- keeps every fact the draft carried
- contains no em dashes and no hype words
- leaves the first-read test with no open question
