# Defer

`Defer` keeps something to run **when the task it is in ends**, whether the task finishes, returns or fails, the last kept first. `Defer(Do, "…")` keeps one call, its arguments read as the line runs; a `def` decorated `@Defer` keeps a block, which reads the task's variables as they are when it runs, and `error`, why the task is ending.

<div class="rl-scene" data-scene="defer"></div>

Here is an example that makes the agent delete a specific git branch and notify the user after a software release.

```python
from runa import Defer, Do

def release():
    Defer(Do, "Tell the user the release is done.")
    Defer(Do, "Delete the branch tmp-release.")
    Do("Cut tmp-release and build it.")
    Do("Tag the release.")
```
