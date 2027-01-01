# research-design-rfc Replay Cases

Replay each prompt in a fresh agent session with this skill installed, and
compare what happens with the expected result.

| Prompt | Expected |
| --- | --- |
| "Write an RFC for letting shared sessions survive a restart" | Loads `research-design-rfc`. Opens with one concrete example of the problem and numbers each decision with what was turned down. |
| "I need a design doc for conversation file uploads before we code it" | Loads `research-design-rfc`. Splits the work into one pull request per step, each with a "finished when" check. |
| "Propose a design for the connector system, I have a few open questions" | Loads `research-design-rfc`. Gives every open question a recommendation and asks the owner to answer them. |
| "Record the decision we made yesterday to use SQLite" | Loads `architecture-decision-record`, not `research-design-rfc`. |
