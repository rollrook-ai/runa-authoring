# return, warn and fail

`return` ends the task or handler **then and there**, handing back a value if it is given one; `warn` **notes a warning** in the trace and shows it to the user while the run goes on; and `fail` ends the task **as failed**, with its text as the reason in `error`.

<div class="rl-scene" data-scene="return-warn-fail"></div>

Here is an example that makes the agent end quietly when the release is already out, warn when tests were skipped, and fail when the tests do not pass.

```runa
task release
  if ask "Is this version already released?"
    return
  if ask "Were any tests skipped?"
    warn "some tests were skipped"
  if not ask "Do the tests pass?"
    fail "the tests failed"
  do "Tag the release."
```
