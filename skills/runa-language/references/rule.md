# rule

`rule` gives the agent a **standing instruction**, kept for the whole session, or for as long as the task it is in runs.

<div class="rl-scene" data-scene="rule"></div>

Here is an example that makes the agent keep one rule for the whole of a release.

```runa
task release
  rule "Never tag on a dirty tree."
  do "Commit the changelog."
  do "Tag the release."
```
