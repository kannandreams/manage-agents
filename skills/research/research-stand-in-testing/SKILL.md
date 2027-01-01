---
name: research-stand-in-testing
version: 1.0.0
description: Test code that calls a paid or outside service against a small fake that speaks the service's protocol, then confirm once against the real service and turn each surprise into a test. Use when testing an integration with a model provider, payment API, or cloud service, when tests cost money to run, or when a fake passed and production failed.
triggers:
  - "mock the api"
  - "fake server for tests"
  - "test without a key"
  - "stand-in for the provider"
allowed-tools: [Read, Write, Bash]
---

# Research Stand-In Testing Skill

## When to invoke this skill

Use it when code depends on a service that costs money, needs a key, or cannot
run in CI.

Do not use it to decide which tests a codebase needs at which layer. That is
`test-strategy`.

## Inputs

- the service's protocol: its requests, responses, and errors
- the client code that calls it
- the owner's go-ahead and a limit for one real run

## Outputs

- a stand-in server that answers as the service does and logs each request
- end-to-end tests that run the real client against the stand-in
- a record of one real run and the surprises it found
- a line in the release notes for anything never tried for real

## Rules

- Make the stand-in speak the service's real wire protocol, and run the real
  client against it end to end. Replacing the client in tests skips the code
  most likely to be wrong.
- Log everything the stand-in receives. The log shows what the client sends,
  which is often not what was intended.
- Break a feature on purpose and see the test notice.
- Do one real run. A fake repeats your own reading of the service, so it
  cannot find what you did not know.
- Get the owner's go-ahead before the real run, and keep it cheap.
- Turn each surprise from the real run into a stand-in behaviour and a test.
  Two that real runs have found: a service reporting a different product name
  than the one requested, which changed the price charged, and an error
  returned inside a success response.
- Say in the release notes what was never tried against the real service.
- The stand-in needs no key. Scripts for the real run read keys from the
  environment.

## Example Workflow

1. Read the protocol and write the stand-in.
2. Point the real client at it and write the end-to-end tests.
3. Break one feature and confirm a test fails.
4. Do one real run with the owner's go-ahead.
5. Add each surprise to the stand-in and the tests.
6. Note in the release notes what remains untested for real.

## Acceptance Criteria

The output is acceptable when it:

- runs the unmodified client against the stand-in
- needs no key and no network to pass in CI
- includes a test that failed when a feature was broken on purpose
- records one real run and each difference it showed
- names in the release notes what was never run for real
