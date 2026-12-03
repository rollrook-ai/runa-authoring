# Modules and imports

A cookbook can span many files. Each `.runa` file is a **module**, named by its path from the cookbook's root without `.runa` (`optimize/diagnose.runa` is `optimize.diagnose`), and a module uses another's tasks and globals by importing it, as Python does.

```python
from runa import Do, Start
from typing import Literal
import prepare
import optimize.diagnose as diag
from deliver import deliver, write_report as report
from .helpers import retry
import runa_authoring.edit
```

- `runa` gives Runa's own names and `typing` Python's annotations; every other import names a module of the cookbook or of a cookbook it depends on. `import os` or any other Python library is refused (RL0126): Runa does not run Python's libraries, so use `Sh`, or ask the agent. `from runa import *` is refused (RL0050): name what the module uses.
- `diag.diagnose(x)` calls a task of an imported module and `diag.THRESHOLD` reads its global; `from deliver import deliver` brings a task in by name. Handlers are not imported.
- Imports stand at the top level (RL0025). Cycles of imports are allowed, as modules only declare and run nothing as they load.
- Each module's top-level `Rule`s hold while its own tasks run; the entry module's hold for the whole session. `Start` stands only in the entry module.

The cookbook is described by `cookbook.toml` at its root: its name, version and description, its entry module, `main.runa` when left out, and the cookbooks it depends on, which `npx @rollrook-ai/cookbooks` fetches. Skills are not listed there; a module declares the [skills](/runa/skills) it uses.

```toml
[cookbook]
name = "release"
version = "0.1.0"
description = "Cut, test and tag a release."
entry = "main.runa"

[dependencies]
runa-authoring = { git = "https://github.com/rollrook-ai/runa-authoring", ref = "v0.1.0" }
```
