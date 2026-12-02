# Text and f-strings

Text is written in quotes, single, double or tripled for several lines, and **only an f-string fills anything in**: in `f"…"`, each `{expression}` is **replaced by its value** when the step runs, `{prompt}` by the words the run was started with, while a plain string keeps its braces as written.

<div class="rl-scene" data-scene="text"></div>

Here is an example that makes the agent tag release 2.4.0 and push the tag.

```runa
from runa import Do


def release():
    version = "2.4.0"
    Do(f"Tag release {version} and push the tag.")
```
