# Values

Every value has **a type**: one of Python's, `str`, `int`, `float`, `bool`, `None`, `list`, `dict` and `tuple`, or one of Runa's, a command's `ShResult`, a `Job`, a `Window`, a `Skill` and a `Failure`. Annotations are optional, and runa-cc checks them and infers the rest.

<div class="rl-scene" data-scene="values"></div>

Here is an example that makes the agent gather four kinds of value before it reviews a branch.

```python
from runa import Ask, AskList, Do, Sh

def review():
    branch = "fix-login"
    files: list[str] = AskList(f"Which files does {branch} change?")
    ready: bool = Ask(f"Is {branch} ready to merge?")
    tests = Sh("make test")
    Do(f"Review {branch}, {len(files)} files, {'ready' if ready else 'not ready'}. The tests printed: {tests.out}")
```
