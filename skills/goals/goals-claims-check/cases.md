# goals-claims-check Replay Cases

Replay each prompt in a fresh agent session with this skill installed, and
compare what happens with the expected result.

| Prompt | Expected |
| --- | --- |
| "Check the claims on the landing page before we publish it" | Loads `goals-claims-check`. Lists every testable sentence and gives each one evidence from the product and a verdict. |
| "The README says we support 12 connectors, is that still right?" | Loads `goals-claims-check`. Counts from the product's own output and proposes generating the number instead of typing it. |
| "Build a demo page showing what the engine works out" | Loads `goals-claims-check`. Fills the page from an export of the program's own output and states what on the page is not real. |
| "Tighten the wording of the README, it reads like an essay" | Loads `reference-voice`, not `goals-claims-check`. |
