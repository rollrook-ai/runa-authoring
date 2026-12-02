# Names

A **name**, of a task, a parameter or a variable, is a Python identifier: letters, digits and `_`, **starting with a letter or `_`**, and not a keyword. **PascalCase names imported from `runa`** (`Do`, `Ask`, `Sh`, `Rule`) are Runa's own, lowercase names such as `len` and `prompt` are Python's built-ins and Runa's built-in values, and none of them may be bound to something else.

<div class="rl-scene" data-scene="names"></div>

Here is an example that makes the agent review pull request 42 against the main branch, in a task named `review_pr_42` with a variable named `base_branch`.

```runa
from runa import Do


def review_pr_42():
    base_branch = "main"
    Do(f"Review the pull request against {base_branch}.")
```
