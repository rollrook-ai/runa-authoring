# while

`while` runs its block **again and again while its condition holds**, at most 100 times unless its `max` gives another number.

<div class="rl-scene" data-scene="while"></div>

Here is an example that makes the agent fix failing tests one at a time until they all pass, trying at most five times.

```runa
task green
  while ask "Is any test still failing?" max 5
    do "Fix the next failing test."
```
