---
name: cookbooks-cli
description: Install, update, list, remove and create Runa cookbooks with npx cookbooks, and pin the skills a cookbook brings as git submodules. Use when a cookbook has to be installed on a machine, a new one started, its skills changed, or its version moved.
---

# npx cookbooks

A cookbook is a git repository: `cookbook.toml`, its `.runa` modules, and its skills as git submodules under `skills/`, each pinned to the commit the cookbook was written against. `npx cookbooks` installs them as `npx skills` installs skills.

- `npx cookbooks add <owner/repo[/path] | git url | path>[@ref]` installs one into `.cookbooks/<name>` here, or with `-g` into `~/.cookbooks/<name>`, with its dependencies, and installs its skills for Claude Code and Codex with `npx skills add`. What was installed, and at which commit, goes into `cookbooks-lock.json`.
- `npx cookbooks list`, `info <name>`, `update [name]`, `remove <name>`; each takes `--json`.
- `npx cookbooks init [dir]` starts a cookbook: `cookbook.toml`, `main.runa`, `skills/`.
- `npx cookbooks skill add <owner/repo | git url>[@ref] [--path <folder>]` adds a skill's repository as a submodule pinned at the ref, with its `[skills]` entry; `skill remove <name>` takes it out. Moving a skill to another version is moving its submodule: `git -C skills/<repo> checkout <tag>`, then commit.
- `npx cookbooks check [dir]` checks it with runa-cc.

`cookbook.toml`:

```toml
[cookbook]
name = "gwatch-cuda-auto-optimization"
version = "0.2.0"
description = "Optimize a GPU kernel with G-Watch within a time budget."
entry = "main.runa"

[dependencies]
runa-authoring = { git = "https://github.com/rollrook-ai/runa-authoring", ref = "v0.1.0" }

[skills]
gwatch-cuda-pc-sampling = { path = "skills/G-Watch/skills/gwatch-cuda-pc-sampling" }
```

A step uses a skill by naming it with `@` (`Profile it with @gwatch-cuda-pc-sampling.`); every skill a step names is in `[skills]`. Bump `version` when a change reaches users, and tag the commit `v<version>`.
