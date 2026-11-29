# Changing a run

A stopped run can be **changed before it goes on**: `set` gives a variable a new value, and `answer` answers its question in the agent's place, whether the run is stopped before the `ask` or the agent has already been asked.

<div class="rl-scene" data-scene="gdb-change"></div>

Here is an example that corrects the version of a release running under the debugger as the agent `ship`, and answers its judgement for the agent.

```runa
task release
  let version = "2.4"
  if ask "Do the tests pass?"
    do "Tag version {version}."

start release
```

```bash
runa-gdb set ship version "2.4.1"
runa-gdb answer ship true
runa-gdb continue ship
```
