# Handlers

A handler is a task under a decorator, `@OnStart`, `@OnEdit("glob")`, `@OnCommand("glob")`, `@OnPrompt` or `@OnIdle`, that runs **each time its event happens**, reads what set it off as `subject`, and with `when=` runs only when its condition holds at that moment.

<div class="rl-scene" data-scene="on"></div>

Here is an example that makes the agent run the tests each time it edits a file under src.

```runa
from runa import Do, OnEdit


@OnEdit("src/**")
def test_on_edit():
    Do("Run the tests.")
```

Here is one that puts back any file the agent changes outside src and tests, and has it say what is left once it is done.

```runa
from runa import Do, OnEdit, OnIdle


@OnEdit("**", when=not subject.startswith(("src/", "tests/")))
def stay_in_lane():
    Do(f"You changed {subject}; put it back as it was.")


@OnIdle
def wrap_up():
    Do("Tell the user what is left to do.")
```
