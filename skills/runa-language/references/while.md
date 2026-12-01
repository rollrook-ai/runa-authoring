# while

`while` runs its block **again and again while its condition holds**. A loop that takes a step (an agent turn, a task call or `Sh`) runs at most 100 times unless `MaxRounds(n)`, first in the condition's `and`, gives another number; a loop that only computes is bounded by runa-rt's step budget instead.

<div class="rl-scene" data-scene="while"></div>

Here is an example that makes the agent fix failing tests one at a time until they all pass, trying at most five times.

```python
from runa import Ask, Do, MaxRounds

def green():
    while MaxRounds(5) and Ask("Is any test still failing?"):
        Do("Fix the next failing test.")
```
