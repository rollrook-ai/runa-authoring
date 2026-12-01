# Do

`Do` hands the agent **its next step**, and the step ends when the agent finishes its turn.

<div class="rl-scene" data-scene="do"></div>

Here is an example that makes the agent build the project, and only then run its tests.

```python
from runa import Do

def build():
    Do("Build the project with make.")
    Do("Run the unit tests.")
```
