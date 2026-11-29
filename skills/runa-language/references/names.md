# Names

A **name**, of a task, a parameter or a variable, is made of letters, digits, `_` and `-`, **starts with a letter or `_`**, and is not a keyword.

<div class="rl-scene" data-scene="names"></div>

Here is an example that makes the agent review pull request 42 against the main branch, in a task named `review-pr-42` with a variable named `base_branch`.

```runa
task review-pr-42
  let base_branch = "main"
  do "Review the pull request against {base_branch}."
```
