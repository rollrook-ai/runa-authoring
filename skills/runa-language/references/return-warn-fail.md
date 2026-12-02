# return, Warn, Fail and print

`return` ends the task or handler **then and there**, handing back a value if it is given one; `Warn` **notes a warning** in the trace and shows it to the user while the run goes on; `Fail` ends the task **as failed**, with its text as the reason, and fails its caller too unless the caller catches it; and `print` writes a line to the trace.

<div class="rl-scene" data-scene="return-warn-fail"></div>

Here is an example that makes the agent end quietly when the release is already out, warn when tests were skipped, and fail when the tests do not pass.

```runa
from runa import Ask, Do, Fail, Warn


def release():
    if Ask("Is this version already released?"):
        return
    if Ask("Were any tests skipped?"):
        Warn("some tests were skipped")
    if not Ask("Do the tests pass?"):
        Fail("the tests failed")
    Do("Tag the release.")
```
