# Stepping

Once a run has stopped, `step`, `next` and `finish` **move it on a little at a time**, `continue` lets it go to the next breakpoint, and `pause` stops it wherever it is.

<div class="rl-scene" data-scene="gdb-stepping"></div>

Here is an example that stops this release, running under the debugger as the agent `ship`, at its `run build`, steps into the build and back out, then runs the tests in one go.

```runa
task release
  run build
  run test
  do "Tag the release."

task build
  do "Build the app."

task test
  do "Run the tests."

start release
```

```bash
runa-gdb break ship 2
runa-gdb continue ship
runa-gdb step ship
runa-gdb finish ship
runa-gdb next ship
```
