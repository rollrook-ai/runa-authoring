# Conditions

A condition is what `if` and `while` test, and it **holds when its value is true**, as Python judges truth: an `Ask` holds when the agent answers yes, a command's result when it exits 0, a text or a list when it is not empty, and `not`, `and` and `or` join them, stopping as soon as the answer is known.

<div class="rl-scene" data-scene="conditions"></div>

Here is an example that makes the agent deploy only when the tests pass and the release notes are ready.

```runa
from runa import Ask, Do, Sh


def ship():
    tests = Sh("make test")
    if tests.ok and Ask("Are the release notes ready?"):
        Do("Deploy the release.")
```
