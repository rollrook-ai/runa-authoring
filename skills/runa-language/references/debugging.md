# Debugging

`runa-gdb` runs a cookbook **under the debugger**, so you can stop its program, see where it is and what it knows, and change it before it goes on.

<div class="rl-scene" data-scene="gdb-overview"></div>

Here is an example that starts a release under the debugger as an agent named `ship`, stops it at its first judgement, and looks at the run. Every other command names the agent it acts on.

```bash
runa-gdb start release --name ship --rook studio --cwd ~/src/app "Ship version 2.4."
runa-gdb break ship ask
runa-gdb continue ship
runa-gdb inspect ship
```

When the task `Start` names takes parameters, give each its value at launch: `runa-gdb start release --arg version=2.4 ...`.

The session's first prompt, the last argument of `runa-gdb start`, is also the run's prompt, which the program reads as `prompt`. `--prompt TEXT`, or `--prompt-file FILE` for a long one, gives the run another. While the run is stopped at entry, `runa-gdb prompt ship` shows the prompt and where it came from, and `runa-gdb prompt ship TEXT` changes it; once the run has begun, its prompt is fixed.
