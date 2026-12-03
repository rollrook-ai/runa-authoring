---
name: runa-cc
description: Check, compile and outline Runa cookbooks with runa-cc, and read its faults. Use after every change to a cookbook, before saving or running it.
---

# runa-cc

runa-cc is Runa's compiler. It parses each module as Python 3.12, checks it against Runa's subset and its types, refuses a program with every fault it finds, each with its file, line, column, an `RL` code and a note on what to write instead, and otherwise compiles it to runa-bin, the form runa-rt runs.

- `runa-cc check <dir or file>`: every fault and warning. A directory is a cookbook, read through its `cookbook.toml`; every `.runa` file in it is checked, imported or not.
- `runa-cc build <dir or file>`: compile the program, the entry module and what it imports.
- `runa-cc outline <dir or file>`: the tasks with their signatures and the types runa-cc infers, their steps and the questions, the imports, the skills each module declares and `Start`, as JSON (outline version 4 for a cookbook, 3 for one module on stdin), for reading a cookbook's shape without reading every line. Its top-level `skills` are the folders installing the cookbook installs.
- `--dep <name>=<dir>` hands a dependency already fetched; otherwise it is looked for in `.cookbooks/<name>` and `~/.cookbooks/<name>`. `npx @rollrook-ai/cookbooks check` runs the same check on an installed cookbook.
- `--format json` gives the faults as JSON.

Work in a loop: change, check, read every fault, fix them all, check again; never leave a cookbook that does not check. A fault's code is explained in the runa-language skill's `references/runa-cc-diagnostics.md`: `RL00xx` is what does not parse or is Python outside Runa's subset (a class, a `lambda`, `import os`), `RL01xx` what parses but does not hold together (a name nothing defines, a skill folder with no `SKILL.md`, a `[skills]` table), `RL09xx` a warning. A warning is worth fixing too: it is usually a step that can never run, a plain string whose `{name}` is not filled in (RL0907), or an `@name` that is only text (RL0909).

In RollRook, the cookbook tools check every edit with the runa-cc built into the app and refuse one that does not compile, with the same faults.
