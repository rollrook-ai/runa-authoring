# Lines and indentation

A statement that opens a block, such as `task` or `if`, is followed by **its body, indented further**, and the body ends where a line comes back to the statement's indentation or less.

<div class="rl-scene" data-scene="lines"></div>

Here is an example that makes the agent tag the release only if the tests passed, and tell the user either way.

```runa
task release
  if ask "Did the tests pass?"
    do "Tag the release."
  do "Tell the user."
```
