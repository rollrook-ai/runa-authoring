# Text literals

Text is written **in double quotes**, and a `{name}` in it is **replaced by the value of the variable** `name` when the step runs.

<div class="rl-scene" data-scene="text"></div>

Here is an example that makes the agent tag release 2.4.0 and push the tag.

```runa
task release
  let version = "2.4.0"
  do "Tag release {version} and push the tag."
```
