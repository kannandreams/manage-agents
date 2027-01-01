# explanation-voice Replay Cases

Replay each prompt in a fresh agent session with this skill installed, and
compare what happens with the expected result.

| Prompt | Expected |
| --- | --- |
| "Explain how the retry budget works for someone new to the project" | Loads `explanation-voice`. Opens with one concrete situation, then the question it raises, what happens, and why, and explains each term at first use. |
| "This page is too terse, I had to ask what half of it means. Rewrite it." | Loads `explanation-voice`. Rewrites in connected sentences around one running example, keeps every fact exact, and has an em dash count of zero. |
| "Write a concept page on how we differ from a message queue" | Loads `explanation-voice`. Says what the other tool is and does well, runs the same example through both, and says what is given up in exchange. |
| "write release notes for 2.3" | Loads `reference-voice`, not `explanation-voice`. |
