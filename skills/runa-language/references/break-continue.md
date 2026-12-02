# break, continue and pass

`break` **leaves the innermost loop** at once, `continue` **skips the rest of the round** and goes on to the loop's next, and `pass` does nothing where a block needs a statement.

<div class="rl-scene" data-scene="break-continue"></div>

Here is an example that makes the agent review each changed file, skipping vendored ones and stopping at the first migration.

```runa
from runa import AskList, Do


def review():
    for file in AskList("Which files changed?"):
        if file.startswith("vendor/"):
            continue
        if "migrations/" in file:
            break
        Do(f"Review {file}.")
```
