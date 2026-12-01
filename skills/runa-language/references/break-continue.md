# break and continue

`break` **leaves the innermost loop** at once, and `continue` **skips the rest of the round** and goes on to the loop's next.

<div class="rl-scene" data-scene="break-continue"></div>

Here is an example that makes the agent review each changed file, skipping vendored ones and stopping at the first migration.

```python
from runa import AskList, Do

def review():
    for file in AskList("Which files changed?"):
        if file.startswith("vendor/"):
            continue
        if "migrations/" in file:
            break
        Do(f"Review {file}.")
```
