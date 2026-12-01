# Sh

`Sh` runs a command in the project **without the agent**, and keeps whether it worked and what it printed: `.ok`, `.out` and `.code`. A non-zero exit does not fail the task; test `.ok`.

<div class="rl-scene" data-scene="sh"></div>

Here is an example that reads the recent commits with git, without the agent, then makes the agent write the release notes from them.

```python
from runa import Do, Sh

def notes():
    log = Sh("git log --oneline")
    Do(f"Write the notes from {log.out}.")
```
