# if, elif, else

`if` runs **the body of the first condition that holds**, trying each `elif` in turn, and the `else` body when none does.

<div class="rl-scene" data-scene="if"></div>

Here is an example that makes the agent open a pull request only once the tests pass.

```runa
task ship
  if ask "Do all the tests pass?"
    do "Open a pull request."
  elif ask "Are the failures flaky?"
    do "Re-run the failing tests."
  else
    do "Fix the failing tests."
```
