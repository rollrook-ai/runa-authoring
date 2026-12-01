# Control flow and data flow

A program's **control flow** is the path it takes through its branches and loops, and its **data flow** is the context that path leaves behind: the variables, what the agent was told and each answer with its reason, so **another branch leaves another context**, which the [debugger](/runa/comparing-runs) can show and compare.

<div class="rl-scene" data-scene="dataflow"></div>

Here is an example whose two branches tell the agent different things, so a run that answers yes and a run that answers no end with different context.

```python
from runa import Ask, AskText, Do

def release():
    version = AskText("Which version is this?")
    if Ask("Do the tests pass?"):
        Do(f"Tag version {version}.")
    else:
        Do(f"Fix the tests before {version} ships.")
```
