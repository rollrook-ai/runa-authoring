# Rule

`Rule` gives the agent a **standing instruction**, kept for the whole session, or for as long as the task it is in runs. In a task, its rules come before its first other statement.

<div class="rl-scene" data-scene="rule"></div>

Here is an example that makes the agent keep one rule for the whole of a release.

```python
from runa import Do, Rule

def release():
    Rule("Never tag on a dirty tree.")
    Do("Commit the changelog.")
    Do("Tag the release.")
```
