# Breakpoints

A breakpoint **stops the run before a statement**: on a line, at every ask, when an event happens, or when a variable changes, and the run waits there until you move it on.

<div class="rl-scene" data-scene="gdb-breakpoints"></div>

Here is an example that stops this release, running under the debugger as the agent `ship`, before it tags, at its judgement, whenever the agent edits the changelog, and whenever its version changes.

```runa
from runa import Ask, Do, Start


def release():
    version = "2.4"
    Do("Cut tmp-release and build it.")
    if Ask("Do the tests pass?"):
        Do(f"Tag the release {version}.")


Start(release)
```

```bash
runa-gdb break ship 8
runa-gdb break ship ask
runa-gdb break ship on edit "CHANGELOG.md"
runa-gdb watch ship version
runa-gdb info breakpoints ship
runa-gdb clear ship 8
```
