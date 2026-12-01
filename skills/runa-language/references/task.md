# def and Start

`def` names a **task**, a block of steps the agent runs in order with the parameters it is given, and `Start` names the task that **runs as the cookbook is loaded**. When that task takes parameters, their values are **given when the run is launched**: in RollRook's launch, at rook's cookbook picker, which asks for each, or with `runa-gdb start --arg`. A parameter with an annotation is parsed from the text it is given (`int`, `float`, `bool`, JSON for a list or dict), and a run does not start without a value for each parameter that has no default.

<div class="rl-scene" data-scene="task"></div>

Here is an example that makes the agent tag release 2.4 as soon as the cookbook is loaded.

```python
from runa import Do, Start

def release():
    tag("2.4")

def tag(version: str) -> None:
    Do("Run every test.")
    Do(f"Tag the release as {version}.")

Start(release)
```

Here is one whose version is given at launch instead of written into the cookbook.

```python
from runa import Do, Start

def release(version: str):
    Do("Run every test.")
    Do(f"Tag the release as {version}.")

Start(release)
```
