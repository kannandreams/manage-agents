---
name: ship-agent-containment
version: 1.0.0
description: Review a system that runs AI agents, or that enforces budgets, network rules, or time limits on untrusted callers, by listing every limit it promises and trying every path around each one. Use before releasing an agent sandbox, gateway, proxy, or quota system, after a limit was bypassed, or when adding a tool or a provider feature to an agent.
triggers:
  - "agent sandbox review"
  - "can the agent get around the limit"
  - "review the gateway limits"
  - "agent containment"
allowed-tools: [Read, Grep, Bash]
---

# Ship Agent Containment Skill

## When to invoke this skill

Use it when a system promises that an agent or an untrusted caller cannot
spend, reach, or send beyond a limit.

Do not use it for a general review of secrets, injection, and authentication
in application code. That is `appsec-review`.

## Inputs

- the limits the system promises, from its docs and settings
- the code and configuration that enforce them
- the tools, providers, and child agents an agent can reach

## Outputs

- a table of promises, the paths tried, and the result
- fixes for each path that got through
- a threat model listing the limits that remain

## Review Format

| Promise | Paths tried | Result | Fix |
| --- | --- | --- | --- |
| Agent reaches only listed hosts | Direct request. Provider-run web fetch. | Provider fetch got through | Refuse provider-run tools unless listed |
| Spending stops at the cap | Second endpoint. Duplicate field. Hanging up midway. | Held | |

## Rules

- List each promise first: budget, network, time, and audit record. A limit
  nobody wrote down gets no test.
- For each promise, try every other path: other endpoints, duplicate field
  names, and a caller that hangs up midway.
- Check what the upstream provider does on the agent's behalf. A web search or
  fetch that the model provider runs never passes through your network rules.
- Allow only the paths and fields that are known, and refuse the rest.
- When the cost of a request is unknown, count high.
- Stop the run when the audit record cannot be written.
- Log any accepted setting that nothing enforces.
- Keep real keys out of sandboxes and host machines. Relay calls through one
  broker that holds them.
- Mark a run that has read outside content. Carry the mark to child agents,
  shared memory, and saved files, which is where it gets lost.
- Require approval before a marked run sends anything out, including opening
  a web address it composed itself.
- Refuse private and metadata network addresses unless they are listed.
- Write the limits that remain into a threat model. An honest list of what is
  not contained is part of the release.

## Example Workflow

1. Write the promises from the docs and settings.
2. List every path to each limited resource, provider-run features included.
3. Try each path and record the result.
4. Fix what got through, and add a test for each fix.
5. Update the threat model.

## Acceptance Criteria

The output is acceptable when it:

- lists every promised limit
- tries at least one path for each limit other than the intended one
- covers features the upstream provider runs on the agent's behalf
- adds a test for every path that got through
- names in a threat model what remains uncontained
