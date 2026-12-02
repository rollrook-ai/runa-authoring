# Runa and Python

Every Runa module is **valid Python 3.12**, so a `.runa` file opened as Python is highlighted, formatted and completed as Python is. Python never runs it, though: `runa-cc` compiles it and `runa-rt` runs it, and Runa is a subset of Python with its own meaning where an agent is involved. This page gathers the places where a reader who knows Python would read something otherwise.

## Names

- **A PascalCase name from `runa` is Runa's.** `Do`, `Ask` and the other asks are turns of the agent; `Sh` and the window calls are work done outside the program, without the agent; `Rule`, `Skill`, `Start`, `Defer` and `MaxRounds` are declarations the compiler reads. A Runa name used without being imported is refused, with the import to add.
- **Lowercase names are plain computation**: Python's built-ins Runa has, evaluated at once, and the built-in values `prompt`, `error`, `agent` and `subject`, which are never imported. Binding any of them, or a name the module imports, is refused, except `prompt`, which is warned of (RL0906).
- **A module imports only `runa`, `typing` and the cookbook's own modules** and those of the cookbooks it depends on ([modules](/runa/modules)). Python's libraries are not there: only the agent may be non-deterministic, so that a run replays exactly, and what would need `os`, `random` or `time` goes through `Sh` or the agent.

## Text

- **Only f-strings fill in.** A plain string keeps its braces as written, so shell, JSON and code in `Sh("…")` need no escapes; a plain string holding `{name}` where `name` is a variable is warned of (RL0907).
- An f-string's braces hold computation only: an agent turn, a task call, `Sh` or a window query there is refused (RL0031). `None` shows as nothing, a window as its description, a skill as its reference, and a job as its result.
- **Triple-quoted text is dedented**, where Python keeps its indentation, so a long step can be indented with the code around it.

## Tasks and variables

- **Every `def` is a task**, with its own frame, rules, defers and place in the trace. Parameters take annotations and constant defaults; `*args`, `**kwargs` and mutable defaults are refused (RL0033). A string opening a module or a task is a docstring for editors, never sent to the agent.
- **Values cross between tasks as copies**: arguments, return values, a job's result and an inline `Defer`'s arguments. Within a task, assignment shares, as in Python.
- **Scope is Python's.** A name assigned anywhere in a task belongs to the whole task; reading it where it may not be set is refused (RL0038), and so is reading a `for` variable after its loop (RL0039).
- **An inner task is not a closure.** A `def` at a task's first level, before its first step, sees its own variables and the module's globals, not the enclosing task's (RL0110). Only a block `@Defer` reads the task's variables.
- **A top-level assignment is a constant**, computed by the compiler from literals, operators, built-ins, f-strings and other globals. Assigning it twice (RL0114), changing it from a task (RL0137) or giving it a value that needs the run (RL0136) is refused, and `global` is not there.
- **`Start(main)` names the task a run starts with**, at the top level of the entry module; `if __name__ == "__main__":` is refused (RL0035). Its parameters take the values given at launch, read as their annotated types.

## Steps

- **An ask is a step, and its answer must be used** (RL0036). `Ask` gives a `bool`, `AskText` a `str`, `AskList` a `list[str]`, and `AskChoice` one of its options, asked again until the agent picks one. `AskText` or `AskList` in a condition tests whether the answer is empty, and is warned of (RL0911).
- **A step stands wherever a value is read**, outside an f-string's braces, a comprehension, a global and a default, and steps run in the order written, each one in the trace.
- **A `while` never runs forever.** One that takes steps runs at most 100 rounds, or the number `MaxRounds(n)` gives as the first part of its condition (`while MaxRounds(5) and Ask("…"):`); one that only computes is bounded by the work `runa-rt` allows between two steps.
- **`when=` on a handler's decorator is tested each time the event happens**, where Python would read it once.
- **`Defer(Do, "…")`** keeps a call for the end of the task, reading its arguments now, as `atexit.register` does; a `def` under `@Defer` reads the task's variables as they are when it runs. As the task ends, defers run last kept first.
- **`Async(task, …)` starts the task in a subagent**, another agent working beside this one, not a coroutine; `Wait(job)` waits for it. `async` and `await` are refused (RL0046).

## Failure

- **A failure propagates.** `Fail`, `raise`, an unanswered ask, an action the user declined and an error of the computation end the task, run its defers, and fail its caller, up to a `try` that catches it ([try](/runa/try)). A failed job does not fail the task that started it.
- `Failure` is the base of every failure, and `ValueError`, `TypeError`, `KeyError`, `IndexError` and `ZeroDivisionError` are its kinds. A bare `except:` and `except Exception` are refused (RL0043).

What Python has and Runa does not is listed, with what to write instead, under [Not supported](/runa/not-supported).
