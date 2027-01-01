# ship-public-repo-readiness Replay Cases

Replay each prompt in a fresh agent session with this skill installed, and
compare what happens with the expected result.

| Prompt | Expected |
| --- | --- |
| "We want to open source this repo next week. What do we need to do?" | Loads `ship-public-repo-readiness`. Scans the full history as well as the current files for private names, emails, and secrets. |
| "Is this repo safe to publish?" | Loads `ship-public-repo-readiness`. Reports findings and the history decision, and checks for a licence, third-party licences, and a security policy. |
| "Everything is ready, the repo can go public" | Loads `ship-public-repo-readiness`. Lists the launch-day steps and leaves the visibility change to the owner. |
| "Check the code for hard-coded secrets and unsafe defaults" | Loads `appsec-review`, not `ship-public-repo-readiness`. |
