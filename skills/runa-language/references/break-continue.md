# break and continue

`break` **leaves the innermost loop** at once, and `continue` **skips the rest of the round** and goes on to the loop's next.

<div class="rl-scene" data-scene="break-continue"></div>

Here is an example that makes the agent review each changed file, skipping vendored ones and stopping at the first migration.

```runa
task review
  for file in ask list "Which files changed?"
    if file contains "vendor/"
      continue
    if file contains "migrations/"
      break
    do "Review {file}."
```
