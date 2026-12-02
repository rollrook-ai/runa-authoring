# Sh

`Sh` runs a command in the project **without the agent**, and gives back a result with whether it worked (`.ok`), what it printed (`.out`) and its exit code (`.code`).

<div class="rl-scene" data-scene="sh"></div>

Here is an example that reads the recent commits with git, without the agent, then makes the agent write the release notes from them.

```runa
from runa import Do, Sh


def notes():
    log = Sh("git log --oneline")
    Do(f"Write the notes from {log.out}.")
```
