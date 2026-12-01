# Text literals

Text is written **in quotes**, and only an **f-string** fills in: a `{name}` in `f"…"` is **replaced by the value of** `name` when the step runs, and may hold any expression that takes no step. In a plain string, braces are just braces.

<div class="rl-scene" data-scene="text"></div>

Here is an example that makes the agent tag release 2.4.0 and push the tag.

```python
from runa import Do

def release():
    version = "2.4.0"
    Do(f"Tag release {version} and push the tag.")
```
