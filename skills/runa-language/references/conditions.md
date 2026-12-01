# Conditions

A condition is what `if` and `while` test, and it **holds or does not** by Python's truth: an `Ask` holds when the agent answers yes, a `ShResult` when the command exits 0, an empty text, list or dict, `0` and `None` do not, and `not`, `and` and `or` join them. `"x" in text` tests for a substring, `"x" in items` for an equal item.

<div class="rl-scene" data-scene="conditions"></div>

Here is an example that makes the agent deploy only when the tests pass and the release notes are ready.

```python
from runa import Ask, Do, Sh

def ship():
    tests = Sh("make test")
    if tests.ok and Ask("Are the release notes ready?"):
        Do("Deploy the release.")
```
