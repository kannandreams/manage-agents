# ship-dependency-pinning Replay Cases

Replay each prompt in a fresh agent session with this skill installed, and
compare what happens with the expected result.

| Prompt | Expected |
| --- | --- |
| "Pin the dependency on the agent CLI, it keeps changing under us" | Loads `ship-dependency-pinning`. Pins an exact version or full commit id, never a branch or floating tag. |
| "Automate dependency upgrades for our base images" | Loads `ship-dependency-pinning`. Tries the newest versions in a scheduled job with no write access and no secrets, and runs end-to-end behaviour. |
| "Upstream fixed a security bug but their main branch is 150 commits ahead of our pin" | Loads `ship-dependency-pinning`. Branches from the old pin and takes only the fix, in its own pull request. |
| "Check our dependencies for known vulnerabilities" | Loads `appsec-review`, not `ship-dependency-pinning`. |
