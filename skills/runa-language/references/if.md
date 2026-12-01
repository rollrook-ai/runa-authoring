# if, elif, else

`if` runs **the body of the first condition that holds**, trying each `elif` in turn, and the `else` body when none does.

<div class="rl-scene" data-scene="if"></div>

Here is an example that makes the agent open a pull request only once the tests pass.

```python
from runa import Ask, Do

def ship():
    if Ask("Do all the tests pass?"):
        Do("Open a pull request.")
    elif Ask("Are the failures flaky?"):
        Do("Re-run the failing tests.")
    else:
        Do("Fix the failing tests.")
```
