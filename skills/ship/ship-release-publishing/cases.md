# ship-release-publishing Replay Cases

Replay each prompt in a fresh agent session with this skill installed, and
compare what happens with the expected result.

| Prompt | Expected |
| --- | --- |
| "Set up release publishing for the CLI to the package registry" | Loads `ship-release-publishing`. Makes a tag build a draft only, with a person approving the publish step. |
| "I published 1.4.0 but users still get 1.3.2" | Loads `ship-release-publishing`. Checks every channel and fills in the channel table before calling anything published. |
| "The release job failed halfway through uploading. Can I rerun it?" | Loads `ship-release-publishing`. Makes each job skip what already exists, because a published version cannot be replaced. |
| "Decide what goes into 1.5.0 and the rollback plan" | Loads `release-management`, not `ship-release-publishing`. |
