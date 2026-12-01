# Lines and indentation

A statement that opens a block, such as `def` or `if`, ends with a **colon and is followed by its body, indented further**, and the body ends where a line comes back to the statement's indentation or less. Any consistent width of spaces works, four is usual, and a tab in the indentation is refused.

<div class="rl-scene" data-scene="lines"></div>

Here is an example that makes the agent tag the release only if the tests passed, and tell the user either way.

```python
from runa import Ask, Do

def release():
    if Ask("Did the tests pass?"):
        Do("Tag the release.")
    Do("Tell the user.")
```
