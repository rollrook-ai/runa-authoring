# Handlers

A decorator, `@OnStart`, `@OnEdit("<glob>")`, `@OnCommand("<glob>")`, `@OnPrompt` or `@OnIdle`, declares a **handler**, a `def` with no parameters that runs **each time its event happens**, reading what set it off as `subject`. `when=` gives it a condition, tested each time.

<div class="rl-scene" data-scene="on"></div>

Here is an example that makes the agent run the tests each time it edits a file under src.

```python
from runa import Do, OnEdit

@OnEdit("src/**")
def test_on_edit():
    Do("Run the tests.")
```
