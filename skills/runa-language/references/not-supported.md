# Not supported

Runa is a subset of Python. What lies outside it is **refused by name**, with what to write instead, never compiled halfway, and every fault in a file is reported at once.

| Python | Write instead | Code |
|---|---|---|
| `class`, dataclasses | a dict, or a tuple | RL0047 |
| `lambda`, functions as values, `key=` | sort tuples, or write a loop | RL0047 |
| generators, `yield`, a generator expression outside the calls that take one | return a list; use a comprehension | RL0047 |
| `with` | `try … finally`, or `Defer` | RL0047 |
| `global`, `nonlocal` | pass values in and return results; globals are constants | RL0047 |
| `del`, `assert`, `match`, `exec`, `eval` | `d.pop(k)` for `del d[k]`; `if not …: Fail(…)` for `assert` | RL0047 |
| `:=`, chained `=`, starred unpacking | one assignment at a time | RL0037 |
| `set`, `frozenset`, set literals and comprehensions | a dict's keys, or a list | RL0048 |
| `%`-formatting of text, bytes, complex numbers, bitwise operators | an f-string | RL0048 |
| `async`, `await` | `Async(task, …)`, then `Wait(job)` | RL0046 |
| a bare `except:`, `except Exception` | catch `Failure`, or the kind you expect | RL0043 |
| `open`, `input`, `map`, `filter`, `getattr`, `type`, `iter`, `next` and other built-ins not listed | read files with `Sh`; use comprehensions | RL0049 |
| methods not listed, dunder names | the [methods Runa has](/runa/builtins) | RL0049 |
| imports other than `runa`, `typing` and the cookbook's modules | `Sh`, or ask the agent | RL0126 |
| `import *`, a decorator other than the handlers and `Defer`, `;` between statements | name what you use; one statement a line | RL0050 |
| `*args`, `**kwargs`, a mutable default, `/` and `*` in a signature | named parameters with constant defaults | RL0033 |
| names of `typing` not listed | the [annotations Runa reads](/runa/typing) | RL0052 |
| `else` after `for` or `while` | a flag, or `break` and a test after the loop | RL0041 |
| `is` against anything but `None` | `==` | RL0040 |
| `if __name__ == "__main__":` | `Start(main)` | RL0035 |
| an agent turn, a task call, `Sh` or a window query in an f-string's braces or a comprehension | keep it in a variable; write a `for` loop | RL0031, RL0051 |

Python's `random`, `time`, `datetime` and file reading stay out for a reason: only the agent may be non-deterministic, so that a run replays and forks exactly. What needs them goes through `Sh`, whose output is recorded, or through the agent.
