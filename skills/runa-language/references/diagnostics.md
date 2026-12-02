# Diagnostics

`runa-cc` reports **every fault in a program at once**, each with its file, line and column, a stable code and a note on what to write instead. RollRook, roost and the VS Code extension show the same reports, as they all check with `runa-cc`. A code is never renumbered or given another meaning; a code that only the old syntax had is retired and not used again.

```text
error[RL0110]: nothing is named vrsion here
 --> release.runa:6:23
  |
6 |     Do(f"Tag release {vrsion}.")
  |                       ^^^^^^ not defined
  |
  = note: did you mean version?

error: release.runa refused: 1 error
```

`runa-cc check --format json` gives the same report as JSON, the form editors and roost read.

## What does not parse, or is outside Runa's Python

Errors `RL00xx` refuse the program.

| Code | Means |
|---|---|
| `RL0001` | The source is longer than a program may be. |
| `RL0002` | A tab in a line's indentation. |
| `RL0003` | A text with no closing quote. |
| `RL0004` | A backslash before a character that is not an escape. |
| `RL0005` | A brace in an f-string that opens or closes no field, or a field with no expression. |
| `RL0006` | A character that begins no token, or a number that does not read. |
| `RL0007` | A top-level statement that does not start at the left margin. |
| `RL0008` | A line indented unlike any block around it. |
| `RL0009` | A line indented as if under a block that nothing opens. |
| `RL0010` | A block opener with no body under it. |
| `RL0011` | A token missing, or of the wrong kind. |
| `RL0012` | Tokens after a statement's end. |
| `RL0013` | A statement that does not belong at the top level of a module. |
| `RL0016` | `elif`, `else`, `except` or `finally` with no `if` or `try` before it. |
| `RL0017` | A `MaxRounds` limit out of range. |
| `RL0019` | A keyword or a token where a value or a statement belongs. |
| `RL0020` | A `Rule` or a `def` outside the top level and the first level of a task. |
| `RL0022` | A pattern given to a handler decorator that takes none, or none to one that needs one. |
| `RL0025` | An `import` or a `from` outside the top level. |
| `RL0026` | A module's name in an import that no file can have. |
| `RL0027` | A `cookbook.toml` that does not parse as TOML. |
| `RL0031` | An agent turn, a task call, `Sh` or a window query inside an f-string's braces. |
| `RL0032` | A `Rule` or an inner `def` after a task's first other statement. |
| `RL0033` | `*args`, `**kwargs`, `/` or `*` in a `def`, a default that is mutable or not constant, or a handler with parameters. |
| `RL0034` | A string statement that is not a module's or a task's docstring. |
| `RL0035` | `if __name__ == "__main__":`. |
| `RL0036` | An `Ask`, `AskText`, `AskList`, `AskChoice`, `AskWindow` or `AskWindows` whose answer is not used. |
| `RL0037` | Chained assignment, `:=`, or a starred value. |
| `RL0038` | A variable read where it may not have been set. |
| `RL0039` | A `for` variable read after its loop. |
| `RL0040` | `is` or `is not` against anything but `None`. |
| `RL0041` | `else` on a `for` or a `while`. |
| `RL0042` | `MaxRounds` anywhere but as the first operand of a `while` condition's `and`. |
| `RL0043` | A bare `except:`, or `except Exception` or `BaseException`. |
| `RL0044` | `Defer` or `Async` given a call, which runs now, instead of what to call; or `Defer` of what it cannot keep. |
| `RL0045` | `error` read outside a block defer. |
| `RL0046` | `async def`, `await`, `async for` or `async with`. |
| `RL0047` | Python that Runa does not have: classes, `lambda`, function values, generators, `with`, `global`, `nonlocal`, `del`, `assert`, `match`. |
| `RL0048` | Python that Runa does not have yet: sets, `%`-formatting of text, bytes, complex numbers, bitwise operators. |
| `RL0049` | A built-in function, method or name that Runa does not have. |
| `RL0050` | `import *`, a decorator Runa does not know, or `;` between statements. |
| `RL0051` | An agent turn, a task call, `Sh` or a window query inside a comprehension, or a generator expression outside the calls that take one. |
| `RL0052` | A name from `typing` that Runa does not have. |
| `RL0053` | A value of a type that does not fit where it is used. |
| `RL0054` | A `return` inside a `finally`. |

## What parses but does not hold together

Errors `RL01xx` refuse the program.

| Code | Means |
|---|---|
| `RL0101` | Two tasks or handlers of one name at one level. |
| `RL0102` | A task inside a task named as a task already seen there. |
| `RL0103` | More than one `Start`. |
| `RL0104` | A `Start` naming no top-level task of the entry. |
| `RL0105` | A call of what is not a task: a handler, or a name of a module that has no such task. |
| `RL0107` | `break` or `continue` outside a loop. |
| `RL0108` | A statement a defer cannot hold. |
| `RL0109` | A `return` with a value inside a defer. |
| `RL0110` | A name nothing defines here. |
| `RL0111` | A field the value does not have. |
| `RL0112` | A `for`, a comprehension or a built-in walking a value that is not iterable. |
| `RL0113` | `Wait` on a value that is not a job. |
| `RL0114` | A global assigned twice. |
| `RL0115` | A keyword, a built-in name or a Runa name bound as a name. |
| `RL0116` | A job tested as a condition. |
| `RL0117` | A handler's pattern that is not a plain string. |
| `RL0119` | A call giving a task or a built-in more, fewer or other arguments than it takes. |
| `RL0121` | Two parameters of one name. |
| `RL0122` | A name a module binds twice. |
| `RL0123` | A variable or parameter named as a module its module imports. |
| `RL0124` | A `Start` in a module other than the entry, or not at the top level. |
| `RL0125` | A relative import above the cookbook's root. |
| `RL0126` | An import naming no module of the cookbook or of its dependencies, a package, or a Python library. |
| `RL0127` | A `from` import naming what its module, package, `runa` or `typing` does not have. |
| `RL0129` | A value in `cookbook.toml` of the wrong kind or form, or no `cookbook.name`. |
| `RL0130` | A cookbook whose entry module is not one of its files. |
| `RL0131` | A skill's path naming no folder. |
| `RL0132` | A skill's folder holding no `SKILL.md`. |
| `RL0133` | A skill's path that is absolute or goes above the cookbook's root. |
| `RL0134` | A `[skills]` table in `cookbook.toml`; modules declare their skills instead. |
| `RL0135` | Globals whose values depend on each other in a cycle. |
| `RL0136` | A global, a default or a pattern whose value needs the run: an agent turn, a task call, `Sh`, a window, `prompt`, or a failing computation. |
| `RL0137` | A global changed: assigned in a task, or mutated by a method or an item assignment. |
| `RL0138` | `Skill(path)` anywhere but as a global's whole value, or with a path that is not a plain string. |

## Warnings

Warnings `RL09xx` are shown but do not refuse the program.

| Code | Means |
|---|---|
| `RL0901` | A statement that can never run. |
| `RL0902` | A `return` with a value in a handler, which nothing reads. |
| `RL0903` | A key `cookbook.toml` does not know. |
| `RL0904` | A module or package of the cookbook named as a dependency, which it hides. |
| `RL0905` | A file of the cookbook, other than its entry, whose path no import can name. |
| `RL0906` | A global, variable or parameter named `prompt`, which hides the run's prompt where it is seen. |
| `RL0907` | A plain string holding `{name}` where `name` is a variable in scope, which is not filled in. |
| `RL0908` | A skill's `SKILL.md` that gives no `name`; the folder's is used. |
| `RL0909` | `@name` in text naming a skill, which is plain text. |
| `RL0910` | A `Literal` compared with a value it can never equal. |
| `RL0911` | `AskText` or `AskList` tested as a condition, which tests whether the answer is empty. |
| `RL0912` | An `except` whose body only passes. |
