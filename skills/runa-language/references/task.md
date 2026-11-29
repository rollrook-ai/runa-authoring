# task and start

`task` names a **procedure**, a block of steps the agent runs in order with the parameters it is given, and `start` names the task that **runs as the cookbook is loaded**. When that task takes parameters, their values are **given when the run is launched**: in RollRook's launch, at rook's cookbook picker, which asks for each, or with `runa-gdb start --arg`. A run does not start without a value for each.

<div class="rl-scene" data-scene="task"></div>

Here is an example that makes the agent tag release 2.4 as soon as the cookbook is loaded.

```runa
task release
  run tag("2.4")

task tag(version)
  do "Run every test."
  do "Tag the release as {version}."

start release
```

Here is one whose version is given at launch instead of written into the cookbook.

```runa
task release(version)
  do "Run every test."
  do "Tag the release as {version}."

start release
```
