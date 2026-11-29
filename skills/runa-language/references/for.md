# for

`for` runs its body **once for each item** of a list, in order, with the item in the name it gives.

<div class="rl-scene" data-scene="for"></div>

Here is an example that makes the agent review three branches, one after another.

```runa
task review
  for branch in ["api", "web", "docs"]
    do "Review the branch {branch}."
```
