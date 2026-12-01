# for

`for` runs its body **once for each item** of a list, a tuple, a string, a dict's keys, a `range`, `enumerate` or `zip`, in order, with the item in the name it gives.

<div class="rl-scene" data-scene="for"></div>

Here is an example that makes the agent review three branches, one after another.

```python
from runa import Do

def review():
    for branch in ["api", "web", "docs"]:
        Do(f"Review the branch {branch}.")
```
