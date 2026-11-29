---
name: runa-cc
description: Check, compile and outline Runa cookbooks with runa-cc, and read its faults. Use after every change to a cookbook, before saving or running it.
---

# runa-cc

runa-cc is Runa's compiler. It refuses a program with every fault it finds, each with its file, line, column and an `RL` code, and otherwise compiles it to runa-bin, the form runa-rt runs.

- `runa-cc check <dir or file>`: every fault and warning. A directory is a cookbook, read through its `cookbook.toml`; every `.runa` file in it is checked, imported or not.
- `runa-cc build <dir or file>`: compile the program, the entry module and what it imports.
- `runa-cc outline <dir or file>`: the tasks, their parameters, the questions, the imports and `start`, as JSON, for reading a cookbook's shape without reading every line.
- `--dep <name>=<dir>` hands a dependency already fetched; otherwise it is looked for in `.cookbooks/<name>` and `~/.cookbooks/<name>`. `npx cookbooks check` runs the same check on an installed cookbook.
- `--format json` gives the faults as JSON.

Work in a loop: change, check, read every fault, fix them all, check again; never leave a cookbook that does not check. A fault's code is explained in the runa-language skill's `references/runa-cc-diagnostics.md`. A warning is worth fixing too: it is usually a step that can never run.

In RollRook, the cookbook tools check every edit with the runa-cc built into the app and refuse one that does not compile, with the same faults.
