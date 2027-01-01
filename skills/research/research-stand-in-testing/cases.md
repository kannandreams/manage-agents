# research-stand-in-testing Replay Cases

Replay each prompt in a fresh agent session with this skill installed, and
compare what happens with the expected result.

| Prompt | Expected |
| --- | --- |
| "Our tests call the model provider and cost money every run. Fix that." | Loads `research-stand-in-testing`. Builds a stand-in that speaks the provider's protocol and runs the real client against it. |
| "Can we test the payment integration without a key in CI?" | Loads `research-stand-in-testing`. Makes the tests pass with no key and no network, and plans one real run with the owner's go-ahead. |
| "The fake server passed everything but production returned an error inside a 200" | Loads `research-stand-in-testing`. Adds the surprise to the stand-in and to a test, and notes what was never tried for real. |
| "What should we unit test versus integration test in this service?" | Loads `test-strategy`, not `research-stand-in-testing`. |
