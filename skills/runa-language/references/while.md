# while and MaxRounds

`while` runs its block **again and again while its condition holds**, at most 100 times when it takes steps, unless its condition begins with `MaxRounds(n)` to give another limit.

<div class="rl-scene" data-scene="while"></div>

Here is an example that makes the agent fix failing tests one at a time until they all pass, trying at most five times.

```runa
from runa import Ask, Do, MaxRounds


def green():
    while MaxRounds(5) and Ask("Is any test still failing?"):
        Do("Fix the next failing test.")
```
