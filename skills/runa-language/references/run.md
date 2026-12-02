# Calling a task

Calling a task runs it with the **arguments** it is given, positional or by keyword, **then comes back** to where it was called, with a copy of the value the task returns; if the task fails, the caller fails too, unless it catches the failure.

<div class="rl-scene" data-scene="run"></div>

Here is an example that makes the agent write the notes for version 2.4 before it tags the release with them.

```runa
from runa import AskText, Do


def release():
    notes = changelog("2.4")
    Do(f"Tag version 2.4 with these notes: {notes}")


def changelog(version: str) -> str:
    notes = AskText(f"What changed in {version}?")
    return notes
```
