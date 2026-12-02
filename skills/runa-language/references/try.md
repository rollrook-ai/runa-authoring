# try, except, finally and raise

A failure **ends the task it happens in and then its caller**, and so on up, until a `try` catches it or the run ends failed. `try` and `except` catch it, `finally` runs however its block is left, and `raise` fails on purpose.

What fails a task: `Fail` or `raise`, an ask still unanswered after three more turns, an action the user declined to confirm, a window closed before its turn, and an error of the computation, such as a missing key or the budget of work between two steps running out. As the task ends, its defers run, last kept first, and then its caller fails with the same failure.

- **Failures are one family.** `Failure`, imported from `runa`, is the base, and `ValueError`, `TypeError`, `KeyError`, `IndexError` and `ZeroDivisionError` are its kinds. `except Failure as failure` catches every failure, and `except KeyError` or `except (KeyError, IndexError) as failure` only those kinds. `str(failure)` and `failure.message` give its reason.
- `else` runs when the `try` block raised nothing, and `finally` runs as the block is left, however it is left, before the task's defers. A `return` inside `finally` is refused (RL0054).
- `raise Failure("…")` and `raise ValueError("…")` fail on purpose, `raise` alone raises again the failure an `except` caught, and `raise … from failure` keeps the cause, shown in the trace.
- A bare `except:`, `except Exception` and `except BaseException` are refused (RL0043): catch `Failure`, or the kind you expect. An `except` that only does `pass` is warned of (RL0912).
- A failed [job](/runa/async) does not fail the task that started it: read its `.error`. Inside a block [`@Defer`](/runa/defer), `error` says why the task is ending.

Here is an example that verifies each lead in turn, warning about and skipping one whose check failed instead of stopping at it.

```runa
from runa import AskList, AskText, Do, Failure, Warn


def verify_all():
    for lead in AskList("Which leads in leads.json are not checked yet?"):
        try:
            source = check(lead)
        except Failure as failure:
            Warn(f"could not check {lead}: {failure}")
            continue
        else:
            Do(f"Mark {lead} as checked against {source}.")
        finally:
            print(f"looked at {lead}")


def check(lead: str) -> str:
    source = AskText(f"Open the primary source for {lead}. What is its URL?")
    if not source.startswith("https://"):
        raise ValueError(f"{lead} has no source to open")
    return source
```
