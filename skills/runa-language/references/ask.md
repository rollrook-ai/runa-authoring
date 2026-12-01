# Ask

`Ask` asks the agent for **a judgement and the reason behind it**, as a step of its own, and gives a `bool`; the reason stays in the trace. `AskText` asks for a `str`, `AskList` for a `list[str]`, and `AskChoice(question, options)` for one of the options, asked again until the answer is one.

<div class="rl-scene" data-scene="ask"></div>

Here is an example that makes the agent judge whether a pull request is ready, and merge it only if it is.

```python
from runa import Ask, Do

def review():
    if Ask("Is the pull request ready?"):
        Do("Merge the pull request.")
```
