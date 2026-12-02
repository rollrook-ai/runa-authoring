# Values

Every value has **one of Python's types**, `str`, `int`, `float`, `bool`, `None`, `list`, `dict` or `tuple`, or one of the few Runa adds for what comes from outside the program: a command's `ShResult`, a `Job`, a `Window`, a `Skill` and a `Failure`. Truth and operators are Python's ([types](/runa/typing), [built-ins](/runa/builtins)).

<div class="rl-scene" data-scene="values"></div>

Here is an example that makes the agent gather four kinds of value before it reviews a branch.

```runa
from runa import Ask, AskList, Do, Sh


def review():
    branch = "fix-login"
    files = AskList(f"Which files does {branch} change?")
    ready = Ask(f"Is {branch} ready to merge?")
    tests = Sh("make test")
    if ready:
        Do(f"Review {branch}: {', '.join(files)}. The tests printed: {tests.out}")
```
