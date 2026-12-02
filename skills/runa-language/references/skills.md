# Skill

`Skill` points the agent to a **skill**, a folder of instructions with a `SKILL.md`, by declaring it as a global of the module that uses it.

`design = Skill("./skills/frontend-design")` declares the skill in the folder at that path, relative to the module's file, and `{design}` in an f-string names it to the agent, which `runa-rt` fills in with the skill's name and where its `SKILL.md` is.

- **The compiler checks the folder.** It must be inside the cookbook, or inside the dependency for a dependency's module (RL0133), it must be there (RL0131), and it must hold a `SKILL.md` (RL0132). A skill's name is the `name:` of its `SKILL.md`, or its folder's name, with warning RL0908, when it gives none. A missing or renamed skill is found when the cookbook is checked, not halfway through a run.
- `Skill(path)` stands only as a global's whole value, with a plain string for its path (RL0138), so every skill is known before the run. A skill is a value like any other: another module may import it, and a task may take it as an argument.
- A skill usually lives in a git submodule under `skills/`, pinned at a commit; installing a cookbook installs every skill its modules declare. `cookbook.toml` has no `[skills]` table (RL0134).
- `@frontend-design` in text is plain text. Written where a declared skill has that name, it is warned of (RL0909), with the f-string to write instead.

Here is an example that has the agent read the frontend design skill before it writes the page.

```runa
from runa import Do, Skill

design = Skill("./skills/frontend-design")


def build():
    Do(f"Read {design}, then write site/index.html.")
```
