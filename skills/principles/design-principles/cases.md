# design-principles Replay Cases

Replay each prompt in a fresh agent session with this skill installed, and
compare what happens with the expected result.

| Prompt | Expected |
| --- | --- |
| "We can either drop the old column now or leave it for a later release. Which should we pick?" | Loads `design-principles`. Chooses to leave it, and names "changes to stored data only add" as the one deciding principle. |
| "Check this proposal against our principles before I start on it" | Loads `design-principles`. Reads the project's own principles file first, then lists the principles each option keeps and breaks. |
| "Should we build it this way? The agent would check its own spending limit." | Loads `design-principles`. Names "enforce a limit from outside the thing it limits" and records any principle knowingly broken with a reason. |
| "Write up why we chose Postgres over DynamoDB" | Loads `architecture-decision-record`, not `design-principles`. |
