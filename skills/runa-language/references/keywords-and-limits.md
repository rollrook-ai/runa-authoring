# Keywords and limits

## Keywords and names

Python's keywords are Runa's, and none may name a task, parameter or variable. Those Runa uses are `def` `return` `if` `elif` `else` `for` `in` `while` `break` `continue` `pass` `try` `except` `finally` `raise` `from` `import` `as` `and` `or` `not` `is` `None` `True` `False`; the rest (`class`, `lambda`, `with`, `async`, `await`, `yield`, `global`, `nonlocal`, `del`, `assert`) are [not supported](/runa/not-supported).

Runa's names, imported from `runa`:

| For | Names |
|---|---|
| agent turns | `Do` `Ask` `AskText` `AskList` `AskChoice` `AskWindow` `AskWindows` |
| jobs | `Async` `Wait` |
| work outside the program, no agent | `Sh` `GetWindows` `GetWindow` `StageWindows` |
| notes and failure | `Warn` `Fail` `Failure` |
| declarations | `Rule` `Skill` `Start` `Defer` `MaxRounds` |
| handlers | `OnStart` `OnEdit` `OnCommand` `OnPrompt` `OnIdle` |
| types | `Window` `Job` `ShResult` `Skill` `Failure` |

Python's built-ins, with no import: `range` `len` `str` `int` `float` `bool` `list` `dict` `tuple` `enumerate` `zip` `min` `max` `sum` `sorted` `reversed` `any` `all` `abs` `round` `print` `isinstance`, and the exceptions `ValueError` `TypeError` `KeyError` `IndexError` `ZeroDivisionError`. From `typing`: `List` `Dict` `Tuple` `Optional` `Union` `Literal` `Any`.

Built-in values, never imported: `prompt` the words the run was started with, `error` why a task is ending (in a block `@Defer`), `agent.model` and `agent.harness` the agent the run is in, and `subject`, in a handler, what set it off. No parameter, variable or global may be named `error`, `agent` or `subject`. One named `prompt` is accepted and hides the built-in where it is seen, with warning RL0906.

## Limits

| | |
|---|---|
| a module | 100,000 characters |
| `while` rounds | 100 by default for a loop that takes a step, `MaxRounds(n)` up to 10,000 |
| work between two steps | 1,000,000 evaluation steps |
| a value | 10 MB of text, or 100,000 items in a list, dict or tuple |
| an `int` | 64 bits |
| an unanswered ask | asked again at the next three turns, then a `Failure` |
| a `Sh` command | ten minutes |
