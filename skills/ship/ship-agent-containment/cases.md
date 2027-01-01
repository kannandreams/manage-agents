# ship-agent-containment Replay Cases

Replay each prompt in a fresh agent session with this skill installed, and
compare what happens with the expected result.

| Prompt | Expected |
| --- | --- |
| "Review the gateway limits before we release the agent sandbox" | Loads `ship-agent-containment`. Lists each promised limit and tries at least one path around each. |
| "Can the agent get around the network allow list?" | Loads `ship-agent-containment`. Checks features the model provider runs on the agent's behalf, such as provider-run web fetch. |
| "We're adding a web search tool to the agent. Anything to check?" | Loads `ship-agent-containment`. Checks that runs which read outside content are marked, and that the mark reaches child agents and saved files. |
| "Review this login handler for injection and broken auth" | Loads `appsec-review`, not `ship-agent-containment`. |
