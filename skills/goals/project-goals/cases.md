# project-goals Replay Cases

Replay each prompt in a fresh agent session with this skill installed, and
compare what happens with the expected result.

| Prompt | Expected |
| --- | --- |
| "How do we know this project is working?" | Loads `project-goals`. Writes goals that each have a measure, a way to check it, a current value, and a target. |
| "Define success criteria for the sync engine and the CLI" | Loads `project-goals`. Writes one to three goals for each subsystem and at least one goal from the user's side. |
| "Our goal is to launch by March. Write the project goals." | Loads `project-goals`. Declines to use the date as a goal and asks what would show that the launch worked. |
| "Plan the Q3 milestone with owners and risks" | Loads `project-milestone`, not `project-goals`. |
