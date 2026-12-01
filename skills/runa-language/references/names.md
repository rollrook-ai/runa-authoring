# Names

A **name**, of a task, a parameter or a variable, is a Python identifier: letters, digits and `_`, **starting with a letter or `_`**. It is not a Python keyword, a Python built-in (`list`, `iter`, `max`…), a name imported from `runa`, or one of `error`, `agent` and `subject`. A cookbook's own name keeps its `-` and is imported with `_`.

<div class="rl-scene" data-scene="names"></div>

Here is an example that makes the agent review pull request 42 against the main branch, in a task named `review_pr_42` with a variable named `base_branch`.

```python
from runa import Do

def review_pr_42():
    base_branch = "main"
    Do(f"Review the pull request against {base_branch}.")
```
