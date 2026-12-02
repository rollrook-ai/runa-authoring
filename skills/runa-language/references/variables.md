# Variables and scope

An assignment gives a value **a name**: at the top level a **global constant**, computed by the compiler and readable by every task and handler, and inside a task a **local** that belongs to the whole task, as in Python, and is seen by that task alone. Every task and handler can also read the built-in **`prompt`**, the words the run was started with (`""` when there were none); a global, variable or parameter named `prompt` hides it, with warning RL0906.

<div class="rl-scene" data-scene="variables"></div>

Here is an example that makes the agent tag a release with the version it is asked for.

```runa
from runa import AskText, Do

REPO = "web-app"


def release():
    version = AskText("Which version is this release?")
    Do(f"Tag {REPO} as {version} and push the tag.")
```
