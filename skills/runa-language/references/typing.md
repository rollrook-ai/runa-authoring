# Typing

Annotations are optional, and `runa-cc` **checks them**. It also infers types where it can, so a program with no annotations is still checked against what each built-in takes and gives. It is not mypy: there are no generics of your own, protocols or `TypedDict`, and what it cannot know is `Any`, checked as the program runs.

## The types

| Type | Written or made by | Holds |
|---|---|---|
| `str` | `"…"`, f-strings, `AskText` | text |
| `int` | `32`, `-1`, `1_000` | a 64-bit integer; past it, `ValueError` |
| `float` | `0.5`, `1e3` | a double |
| `bool` | `True`, `False`, `Ask` | a yes or no |
| `None` | `None` | nothing |
| `list[T]` | `[…]`, `AskList` | items in order, which can be changed |
| `dict[K, V]` | `{"k": v}` | keys that are `str`, `int` or `bool`, in the order put in |
| `tuple[…]` | `(a, b)`, `a, b` | items in order, which cannot be changed |
| `ShResult` | `Sh(…)` | `.ok`, `.out` and `.code` of a command |
| `Job[T]` | `Async(…)` | `.result`, `.error` and `.done` of a task started beside |
| `Window` | the [window](/runa/windows) calls | `.app` and `.title` of a window on screen |
| `Skill` | `Skill(…)` | a [skill](/runa/skills) the agent is pointed to |
| `Failure` | `except Failure as failure` | `.message`, why something failed |

**Truth is Python's.** `0`, `0.0`, `""`, `[]`, `{}`, `()` and `None` are false, and every other number, text and container is true. A `ShResult` is true when its command exited 0. A `Window` is always true, and an absent one is `None`. A `Job` cannot be tested as a condition (RL0116): test its `.done`, `.error` or `.result`.

## Annotations

Annotations go on parameters, after `->` for what a task returns, on an assignment's target (`kept: list[str] = AskList(…)`) and on globals. They are spelled:

| From | Spellings |
|---|---|
| Python | `str`, `int`, `float`, `bool`, `None`, `list[T]`, `dict[K, V]`, `tuple[A, B]`, `tuple[T, ...]`, `A \| B`, `T \| None` |
| `typing` | `List`, `Dict`, `Tuple`, `Optional`, `Union`, `Literal`, `Any` |
| `runa` | `Window`, `Job[T]`, `ShResult`, `Skill`, `Failure` |

Any other name of `typing`, such as `Callable` or `TypeVar`, is refused (RL0052).

## What Runa's calls give

| Call | Type |
|---|---|
| `Ask(…)` | `bool` |
| `AskText(…)` | `str` |
| `AskList(…)` | `list[str]` |
| `AskChoice(question, options)` | `Literal[…]` of the options when they are known before the run, else `str` |
| `AskWindow(…)`, `GetWindow(…)` | `Window \| None` |
| `AskWindows(…)`, `GetWindows(…)`, `StageWindows()` | `list[Window]` |
| `Sh(…)` | `ShResult` |
| `Async(task, …)` | `Job[R]`, where `R` is what the task returns |
| `Do`, `Warn`, `Wait`, `Rule`, `print` | `None` |
| `Fail` | never returns |

## What is checked

- **Before the run:** arguments against parameters and against the built-ins; operators, methods and fields against the types they are used on; a `Literal` compared with a text it can never equal (warning RL0910); that a task annotated to return a value returns one on every path; and that an `Optional` is narrowed before it is used, so `Do(…, on=GetWindow("Mail"))` is refused until `None` has been ruled out with `if inbox is None: Fail(…)`. A type fault is RL0053.
- **As the run goes:** a task's annotated parameters as it is called and its annotated return as it ends, raising `TypeError` on a mismatch. The agent's answers have the type of their ask and nothing narrower: `int(AskText("How many?"))` raises `ValueError` when the agent writes "three".
- **At launch:** the task `Start` names takes its parameters from the launch, which gives text. An annotated parameter is read from that text as its type (`int`, `float`, `bool`, or JSON for a list or a dict), and a launch whose value does not read is refused. A parameter with a default may be left out.

Here is an example that makes the agent sort an issue into one of three kinds and label it, the issue's number given at launch.

```runa
from typing import Literal
from runa import AskChoice, Do, Start

KINDS = ["bug", "feature", "question"]


def triage(issue: int) -> Literal["bug", "feature", "question"]:
    kind = AskChoice(f"Is issue {issue} a bug, a feature or a question?", KINDS)
    Do(f"Label issue {issue} as {kind}.")
    return kind


Start(triage)
```
