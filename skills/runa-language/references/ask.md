# Ask, AskText, AskList and AskChoice

An ask asks the agent for **a judgement and the reason behind it**, as a step of its own: `Ask` gives `True` or `False`, with the reason kept in the trace, `AskText` the answer in words, `AskList` a list of items, and `AskChoice` **one of the options** it is given.

<div class="rl-scene" data-scene="ask"></div>

Here is an example that makes the agent judge whether a pull request is ready, and merge it only if it is.

```runa
from runa import Ask, Do


def review():
    if Ask("Is the pull request ready?"):
        Do("Merge the pull request.")
```
