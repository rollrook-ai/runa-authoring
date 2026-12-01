# Changing a run

A stopped run can be **changed before it goes on**: `set` gives a variable a new value, written as a Python literal, and `answer` answers its question in the agent's place, whether the run is stopped before the `Ask` or the agent has already been asked.

<div class="rl-scene" data-scene="gdb-change"></div>

Here is an example that corrects the version of a release running under the debugger as the agent `ship`, and answers its judgement for the agent.

```python
from runa import Ask, Do, Start

def release():
    version = "2.4"
    if Ask("Do the tests pass?"):
        Do(f"Tag version {version}.")

Start(release)
```

```bash
runa-gdb set ship version '"2.4.1"'
runa-gdb answer ship true
runa-gdb continue ship
```
