---
name: ship-release-publishing
version: 1.0.0
description: Publish a versioned package or binary to registries so that the files released are the files reviewed, a person takes the publish step, and a half-failed release can be run again. Use when setting up or running publishing to a release page, a package registry, or a container registry, or when a release was reported as published and was not.
triggers:
  - "publish the package"
  - "set up release publishing"
  - "release workflow for the registry"
  - "the release did not publish"
allowed-tools: [Read, Bash]
---

# Ship Release Publishing Skill

## When to invoke this skill

Use it for the mechanics of getting built files onto release pages and
registries.

Do not use it to decide scope, validation, rollback, and the go-ahead for a
release. That is `release-management`. Do not use it to design the build and
test stages. That is `ci-cd-pipeline`.

## Inputs

- the version number and where it is defined
- the channels: release page, each registry, install script, site
- the changelog entry

## Outputs

- a release job that builds a draft from a tag
- a publish job that uploads the reviewed files after a person approves
- a channel table showing each channel checked after publishing

## Channel Check Format

| Channel | Expected version | Seen | Checked by |
| --- | --- | --- | --- |
| Release page | 1.4.0 | 1.4.0, published | Opening the page signed out |
| Package registry | 1.4.0 | 1.3.2 | Installing into an empty folder |

## Rules

- Keep one source for the version number. CI checks that the tag, the
  version, the changelog entry, and the branch agree.
- A tag builds a draft only. A person publishes it.
- Check the changelog against the commit log. A whole feature area can be
  missing from a changelog that reads well.
- Diff the lockfile after a version bump. A bump can move unrelated
  third-party versions.
- Install the built package into an empty folder and use it. Test the
  package, not the source tree.
- Dry-run the release job before the first real run.
- Publish with short-lived credentials behind a human approval. Pin CI
  actions to commit hashes.
- Upload the files that were reviewed. Do not rebuild at publish time.
- A published version cannot be replaced. Make each job safe to run again by
  skipping what already exists.
- Say "published" only after checking every channel. A draft looks finished
  from the inside.
- Install the published copy from a clean machine.
- List the one-off manual steps for a first publish to a registry.

## Example Workflow

1. Confirm the version, tag, and changelog agree.
2. Tag, and let the job build the draft.
3. Install the draft's files into an empty folder and use them.
4. Ask the owner to publish.
5. Check each channel and fill in the table.
6. Install the published copy from a clean machine.

## Acceptance Criteria

The output is acceptable when it:

- builds a draft from a tag and publishes only after a person approves
- uploads the same files that were tested
- can be run again after a partial failure without error
- stores no long-lived registry password
- shows every channel checked after publishing
