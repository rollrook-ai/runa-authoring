# Variables and scope

An assignment gives a value **a name**: at the top level a **global** constant that every task and handler can read and none can change, and inside a task a **local** that belongs to the whole task, is seen by that task alone, and hides a global of its name.

<div class="rl-scene" data-scene="variables"></div>

Here is an example that makes the agent tag a release with the version it is asked for.

```python
from runa import AskText, Do

repo = "web-app"

def release():
    version = AskText("Which version is this release?")
    Do(f"Tag {repo} as {version} and push the tag.")
```
