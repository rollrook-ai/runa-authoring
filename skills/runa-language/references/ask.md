# ask

`ask` asks the agent for **a judgement and the reason behind it**, as a step of its own.

<div class="rl-scene" data-scene="ask"></div>

Here is an example that makes the agent judge whether a pull request is ready, and merge it only if it is.

```runa
task review
  if ask "Is the pull request ready?"
    do "Merge the pull request."
```
