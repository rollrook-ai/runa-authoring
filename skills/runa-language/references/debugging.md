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

When the start task takes parameters, give each its value at launch: `runa-gdb start release --arg version=2.4 ...`.
