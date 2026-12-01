# return, Warn and Fail

`return` ends the task or handler **then and there**, handing back a value if it is given one; `Warn` **notes a warning** in the trace and shows it to the user while the run goes on; and `Fail` ends the task **as failed**, the same as `raise Failure(…)`. A failure **propagates**: the caller fails with it, and its caller, until a `try … except Failure` catches it or the run ends failed.

<div class="rl-scene" data-scene="return-warn-fail"></div>

Here is an example that makes the agent end quietly when the release is already out, warn when tests were skipped, and fail when the tests do not pass.

```python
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

Here is one that releases every package it is given, warning of a package whose release failed and going on with the next.

```python
from runa import Do, Failure, Warn

def release_all(packages: list[str]) -> None:
    for package in packages:
        try:
            release_one(package)
        except Failure as failure:
            Warn(f"could not release {package}: {failure}")

def release_one(package: str) -> None:
    Do(f"Tag and publish {package}.")
```
