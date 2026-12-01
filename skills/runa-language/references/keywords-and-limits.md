# Keywords and limits

## Keywords

Python's keywords are reserved, and so are `error`, `agent` and `subject`. No task, parameter or variable may be named one, nor a Python built-in (`list`, `max`, `iter`…) or a name the module imports from `runa`. `prompt` may be bound, with a warning, as it hides the run's prompt.

Runa's own names are imported from `runa`:

| | |
|---|---|
| agent turns | `Do` `Ask` `AskText` `AskList` `AskChoice` `AskWindow` `AskWindows` |
| jobs | `Async` `Wait` |
| without the agent | `Sh` `GetWindows` `GetWindow` `StageWindows` |
| notes and failure | `Warn` `Fail` `Failure` |
| declarations | `Rule` `Skill` `Start` `Defer` `MaxRounds` |
| handlers | `OnStart` `OnEdit` `OnCommand` `OnPrompt` `OnIdle` |
| types | `Window` `Job` `ShResult` `Skill` `Failure` |

`prompt`, `error`, `agent` and `subject` are read without an import.

## Limits

| | |
|---|---|
| a module's length | 100,000 characters |
| `while` rounds, for a loop that takes a step | 100 by default, `MaxRounds(n)` up to 10,000 |
| computation between two steps | 1,000,000 evaluation steps |
| a value | 10 MB for a `str`, 100,000 items for a `list`, `dict` or `tuple` |
| an `int` | 64 bits |
| an unanswered `Ask` | asked again at the next three turns, then a `Failure` |
| a `Sh` command | ten minutes |
