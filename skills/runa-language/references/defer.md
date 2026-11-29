# defer

`defer` keeps something to run **when the task it is in ends**, whether the task finishes, returns or fails, with its variables as they were when it was kept.

<div class="rl-scene" data-scene="defer"></div>

Here is an example that makes the agent delete a specific git branch and notify the user after a software release.

```runa
task release
  defer do "Delete the branch tmp-release."
  defer do "Tell the user the release is done."
  do "Cut tmp-release and build it."
  do "Tag the release."
```
