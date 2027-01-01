# research-generality-test Replay Cases

Replay each prompt in a fresh agent session with this skill installed, and
compare what happens with the expected result.

| Prompt | Expected |
| --- | --- |
| "We claim the rule language fits any domain. Is this general enough?" | Loads `research-generality-test`. Picks two deliberately different use cases and writes the hardest example of each first. |
| "Before we freeze the API of the plugin SDK, what should we do?" | Loads `research-generality-test`. Builds two use cases outside the core and gates the freeze on a strain log. |
| "The core keeps getting special cases for the billing module" | Loads `research-generality-test`. Logs each strain, and admits a construct to the core only when both cases use it. |
| "Define the boundary and interfaces of the billing service" | Loads `service-design`, not `research-generality-test`. |
