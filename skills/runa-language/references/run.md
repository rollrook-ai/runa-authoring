# Calling a task

A call runs another task with the **arguments** it is given, **then comes back** to where it was called, bringing back the value the task returns. A call may stand wherever a value is read, except inside an f-string's braces, a comprehension, a global or a default. If the task fails, the call fails too, unless a `try` catches it.

<div class="rl-scene" data-scene="run"></div>

Here is an example that makes the agent write the notes for version 2.4 before it tags the release with them.

```python
from runa import AskText, Do

def release():
    notes = changelog("2.4")
    Do(f"Tag version 2.4 with these notes: {notes}")

def changelog(version: str) -> str:
    notes = AskText(f"What changed in {version}?")
    return notes
```
