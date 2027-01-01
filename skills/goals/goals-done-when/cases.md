# goals-done-when Replay Cases

Replay each prompt in a fresh agent session with this skill installed, and
compare what happens with the expected result.

| Prompt | Expected |
| --- | --- |
| "Here is my task list for the importer. Add a definition of done to each item." | Loads `goals-done-when`. Writes each "done when" line as something observed, such as command output, not as an activity. |
| "Plan this work but skip the week estimates, just give me the order" | Loads `goals-done-when`. Orders steps by what each needs, with no dates or durations. |
| "The plan has five phases with dates but I can't tell when any phase is finished" | Loads `goals-done-when`. Adds a checkable line to every step and a continue, change course, or stop gate to every stage. |
| "Split issue #42 into tasks" | Loads `issue-breakdown`, not `goals-done-when`. |
