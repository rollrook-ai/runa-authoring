# Comparing runs

A run can be **forked at a judgement** and carried on with another answer, or another value for a variable, and two runs **compared step by step**: `context` shows what a run knew at any point, `fork` makes the new run, and `diff` shows where the two part, what each was told and answered from there, and the tokens and time each took.

<div class="rl-scene" data-scene="gdb-compare"></div>

Here is an example that forks a release, running under the debugger as the agent `ship`, at its judgement on the tests, answers it no in a new run named `retry`, and compares the two.

```python
from runa import Ask, Do, Start

def release():
    if Ask("Do the tests pass?"):
        Do("Tag the release.")

Start(release)
```

```bash
runa-gdb context ship
runa-gdb fork ship --seq 6 --answer false --why "auth.spec fails" --run-id retry
runa-gdb diff ship retry
```
