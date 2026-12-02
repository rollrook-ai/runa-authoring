# Stepping

Once a run has stopped, `step`, `next` and `finish` **move it on a little at a time**, `continue` lets it go to the next breakpoint, and `pause` stops it wherever it is.

<div class="rl-scene" data-scene="gdb-stepping"></div>

Here is an example that stops this release, running under the debugger as the agent `ship`, at its call of `build`, steps into the build and back out, then runs the tests in one go.

```runa
from runa import Do, Start


def release():
    build()
    test()
    Do("Tag the release.")


def build():
    Do("Build the app.")


def test():
    Do("Run the tests.")


Start(release)
```

```bash
runa-gdb break ship 5
runa-gdb continue ship
runa-gdb step ship
runa-gdb finish ship
runa-gdb next ship
```
