# for

`for` runs its body **once for each item** of what it walks, a list, a tuple, a text, a dict's keys, a `range` or what `enumerate` and `zip` give, in order, with the item in the name it gives.

<div class="rl-scene" data-scene="for"></div>

Here is an example that makes the agent review three branches, one after another.

```runa
from runa import Do


def review():
    for branch in ["api", "web", "docs"]:
        Do(f"Review the branch {branch}.")
```
