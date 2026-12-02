# Defer

`Defer` keeps something to run **when the task it is in ends**, whether the task finishes, returns or fails: `Defer(Do, "…")` keeps a call with its arguments as they are now, a `def` under `@Defer` reads the task's variables as they are when it runs, and defers run **last kept first**.

<div class="rl-scene" data-scene="defer"></div>

Here is an example that makes the agent delete a specific git branch and notify the user after a software release. The defers run last kept first, so the user is told before the branch is deleted.

```runa
from runa import Defer, Do


def release():
    Defer(Do, "Delete the branch tmp-release.")
    Defer(Do, "Tell the user the release is done.")
    Do("Cut tmp-release and build it.")
    Do("Tag the release.")
```

Here is one whose clean-up says why the release ended, if it failed.

```runa
from runa import Defer, Do, Sh


def release():
    @Defer
    def report():
        if error:
            Do(f"Tell the user the release stopped: {error}")
        else:
            Do("Tell the user the release is out.")

    Sh("git switch -c tmp-release")
    Do("Build tmp-release and tag it.")
```
