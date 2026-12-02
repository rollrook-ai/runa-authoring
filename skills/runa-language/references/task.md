# def and Start

`def` names a **task**, a block of steps the agent runs in order with the parameters it is given, and `Start` names the task that **runs as the cookbook is loaded**. When that task takes parameters, their values are **given when the run is launched**: in RollRook's launch, at rook's cookbook picker, which asks for each, or with `runa-gdb start --arg`. A run does not start without a value for each, unless the parameter has a default. Every run also has a **prompt**, the words it was started with, which any task reads as `prompt`, so a cookbook that works from the user's request needs no parameter for it.

<div class="rl-scene" data-scene="task"></div>

Here is an example that makes the agent tag release 2.4 as soon as the cookbook is loaded.

```runa
from runa import Do, Start


def release():
    tag("2.4")


def tag(version: str) -> None:
    Do("Run every test.")
    Do(f"Tag the release as {version}.")


Start(release)
```

Here is one whose version is given at launch instead of written into the cookbook.

```runa
from runa import Do, Start


def release(version: str):
    Do("Run every test.")
    Do(f"Tag the release as {version}.")


Start(release)
```

Here is one that fixes whatever bug the run was started with, as in `runa-rt run start --prompt "The login form rejects valid emails."`.

```runa
from runa import Do, Start


def fix():
    Do(f"Reproduce this bug with a failing test: {prompt}")
    Do("Fix the bug until the test passes.")


Start(fix)
```
