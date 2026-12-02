# Python built-ins

The everyday part of Python is there: its built-in functions, the methods of text, lists and dicts, and comprehensions, **evaluated by `runa-rt`** between the agent's turns, with Python's results.

**Operators are Python's**: `+ - * / // % **` on numbers; `+` and `*` on text, lists and tuples; `== != < <= > >=`, chained as in `0 < n <= limit`; `in` and `not in` for a substring of a text, an equal item of a list or tuple, or a key of a dict; `and`, `or` and `not`, which stop as soon as the answer is known; `x if c else y`; `is None` and `is not None`; and indexing and slicing, negative indices included. A wrong index raises `IndexError`, a missing key `KeyError`, a division by zero `ZeroDivisionError`, and `"a" + 1` a `TypeError`, refused before the run when the types are known.

| Built-in | Notes |
|---|---|
| `len`, `range`, `enumerate`, `zip` | `zip(…, strict=True)` too |
| `str`, `int`, `float`, `bool` | `int("3 apples")` raises `ValueError`; `int(x, base)` too |
| `list`, `dict`, `tuple` | from an iterable, from pairs, or `dict(a=1)` |
| `min`, `max`, `sum`, `any`, `all` | `min` and `max` of an iterable or of several values, with `default=` |
| `sorted`, `reversed` | `sorted(x, reverse=True)`; no `key=`, so sort tuples to sort by a field |
| `abs`, `round` | `round` rounds halves to even, as Python's does |
| `isinstance(x, T)` | `T` one of the [types](/runa/values), or a tuple of them |
| `print(*values, sep=…)` | writes a line to the run's trace, shown in RollRook and by `runa-gdb`; never sent to the agent |

| On | Methods |
|---|---|
| `str` | `split`, `rsplit`, `splitlines`, `join`, `strip`, `lstrip`, `rstrip`, `lower`, `upper`, `title`, `startswith`, `endswith`, `replace`, `find`, `count`, `format`, `removeprefix`, `removesuffix`, `isdigit` |
| `list` | `append`, `extend`, `insert`, `pop`, `remove`, `index`, `count`, `copy`, `sort`, `reverse`, `clear` |
| `dict` | `get`, `keys`, `values`, `items`, `pop`, `update`, `setdefault`, `copy`, `clear` |

A built-in or a method not listed is refused before the run when the type it is called on is known (RL0049), and raises `TypeError` as the run goes otherwise. Python's exceptions `ValueError`, `TypeError`, `KeyError`, `IndexError` and `ZeroDivisionError` need no import.

**Comprehensions.** List and dict comprehensions take any number of `for` and `if` clauses. A generator expression is allowed as the only argument of `any`, `all`, `sum`, `min`, `max`, `sorted`, `list`, `tuple`, `dict` or `str.join`, which use it up at once. A comprehension holds computation only: an agent turn, a task call, `Sh` or a window query inside one is refused (RL0051), so that each step shows in the trace; write a `for` loop. `Async`, which takes no turn of this agent, is the one exception.

**Limits.** The work between two steps is bounded: `runa-rt` stops a task that computes for more than 1,000,000 evaluation steps without one, or makes a text of more than 10 MB or a list, dict or tuple of more than 100,000 items, with a `Failure` that a `try` can catch.

Here is an example that lists the project's Markdown pages without the agent, then has the agent check the links in each.

```runa
from runa import Do, Sh


def check_docs():
    files = Sh("git ls-files").out.splitlines()
    pages = sorted(name for name in files if name.endswith(".md"))
    if not pages:
        return
    longest = max(len(name) for name in pages)
    print(f"{len(pages)} pages, the longest name {longest} characters")
    for index, name in enumerate(pages, start=1):
        Do(f"Check the links in {name} ({index} of {len(pages)}).")
```
