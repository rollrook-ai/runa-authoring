# Inspecting a run

A stopped run **shows where it is and what it knows**: `print` shows one variable, `backtrace` the tasks that led there, and `inspect` everything at once.

<div class="rl-scene" data-scene="gdb-inspect"></div>

Here is an example that looks at a release stopped inside its build, running under the debugger as the agent `ship`.

```python
from runa import AskText, Do, Start

def release():
    version = AskText("Which version is this?")
    build(version)

def build(version: str) -> None:
    Do(f"Build version {version}.")

Start(release)
```

```bash
runa-gdb print ship version
runa-gdb backtrace ship
runa-gdb inspect ship
```
