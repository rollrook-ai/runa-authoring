# Lines and indentation

A statement that opens a block, such as `def` or `if`, **ends in a colon** and is followed by **its body, indented further**; the body ends where a line comes back to the statement's indentation or less. Any consistent number of spaces works and four is usual, a tab in the indentation is refused, and as in Python a line break inside brackets does not end the statement.

<div class="rl-scene" data-scene="lines"></div>

Here is an example that makes the agent tag the release only if the tests passed, and tell the user either way.

```runa
from runa import Ask, Do


def release():
    if Ask("Did the tests pass?"):
        Do("Tag the release.")
    Do("Tell the user.")
```
