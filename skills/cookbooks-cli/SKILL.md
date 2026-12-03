---
name: cookbooks-cli
description: Install, update, list, remove and create Runa cookbooks with npx @rollrook-ai/cookbooks, and pin the skills a cookbook's modules reference as git submodules. Use when a cookbook has to be installed on a machine, a new one started, its skills changed, or its version moved.
---

# npx @rollrook-ai/cookbooks

A cookbook is a git repository: `cookbook.toml`, its `.runa` modules, and its skills as git submodules under `skills/`, each pinned to the commit the cookbook was written against. `npx @rollrook-ai/cookbooks` installs them as `npx skills` installs skills.

- `npx @rollrook-ai/cookbooks add <owner/repo[/path] | git url | path>[@ref]` installs one into `.cookbooks/<name>` here, or with `-g` into `~/.cookbooks/<name>`, with its dependencies, and installs the skill folders its modules reference, as `runa-cc outline` lists them, for Claude Code and Codex with `npx skills add`. What was installed, and at which commit, goes into `cookbooks-lock.json`.
- `npx @rollrook-ai/cookbooks list`, `info <name>`, `update [name]`, `remove <name>`; each takes `--json`.
- `npx @rollrook-ai/cookbooks init [dir]` starts a cookbook: `cookbook.toml`, `main.runa`, `skills/`.
- `npx @rollrook-ai/cookbooks skill add <owner/repo | git url>[@ref] [--path <folder>]` adds a skill's repository as a submodule under `skills/` pinned at the ref, and reports the skill's folder and name; it does not touch `cookbook.toml`. `skill remove <skills/repo | repo>` takes the submodule out, and is refused while a module still references a skill in it. Moving a skill to another version is moving its submodule: `git -C skills/<repo> checkout <tag>`, then commit.
- `npx @rollrook-ai/cookbooks check [dir]` checks it with runa-cc.

`cookbook.toml`:

```toml
[cookbook]
name = "gwatch-cuda-auto-optimization"
version = "0.2.0"
description = "Optimize a GPU kernel with G-Watch within a time budget."
entry = "main.runa"

[dependencies]
runa-authoring = { git = "https://github.com/rollrook-ai/runa-authoring", ref = "v0.1.0" }
```

A module declares each skill it uses as a global holding `Skill` of its folder, the path relative to the module's file, and a step names it in an f-string:

```python
from runa import Do, Skill

pc_sampling = Skill("./skills/G-Watch/skills/gwatch-cuda-pc-sampling")

def profile() -> None:
    Do(f"Profile it with {pc_sampling}.")
```

`cookbook.toml` names no skills: runa-cc refuses a `[skills]` table (RL0134), and `@gwatch-cuda-pc-sampling` in text is plain text. Bump `version` when a change reaches users, and tag the commit `v<version>`.
