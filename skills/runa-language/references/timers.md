# Sleep and timers

`Sleep` pauses a task for a time; `After` and `Every` run a task later, once or again and again; `Cancel` stops a timer. All four come from `runa` and need a runa-cc that writes runa-bin 6 and a runa-rt that runs it. A program that uses none of them is still written as runa-bin 5.

```python
from runa import After, Ask, Cancel, Do, Every, Sh, Sleep, Start, Timer

def watch(pr: int):
    poll: Timer = Every(300, check_ci, pr)          # every 5 minutes, the first in 5 minutes
    After(3600, remind, f"PR {pr} has waited an hour for review.")
    Do(f"Open PR {pr} and say what it changes.")
    Sleep(90)                                       # no agent turn; nothing is told the agent
    Do(f"Read the first review comments on PR {pr}.")
    if Ask(f"Is PR {pr} merged?"):
        Cancel(poll)

def check_ci(pr: int):
    if not Sh(f"gh pr checks {pr}"):
        Do(f"The CI of PR {pr} failed; find out why and fix it.")

def remind(text: str):
    Do(text)

Start(watch)
```

| Call | Does | Gives |
|---|---|---|
| `Sleep(seconds)` | waits at least `seconds` (0 or more), then the task goes on. A statement only | `None` |
| `After(seconds, task, *args, **kwargs)` | runs `task(*args, **kwargs)` once, `seconds` from now | `Timer` |
| `Every(seconds, task, *args, **kwargs)` | runs it every `seconds` (at least 1), the first time `seconds` from now, until cancelled | `Timer` |
| `Cancel(timer)` | stops the timer; one that ran out or was cancelled is left as it is, and a firing already running finishes. A statement only | `None` |

## How they run

- **The seconds come first, then the task, then its arguments**, as `Async` names a task: `After(5, check, "ci")`. The arguments are evaluated and copied when the timer is set.
- **A timer's task runs in the run's own agent**, the session's, between its turns, as a handler does, even when the timer was set inside a job. When it comes due it is queued and runs before the program's next instruction: as the agent's current turn ends, or at once while the program sleeps or has nothing left to do. It may set and cancel timers itself.
- **Firings of one timer never overlap.** One due while the last is still queued or running is skipped, and the trace shows `timer_skipped`. An `Every` that missed several periods runs once and keeps its schedule.
- **Timers outlive the task that set them.** The run stays alive, `sleeping`, while any timer is pending, and is done only once every `After` has run and every `Every` is cancelled. `Wait()` waits for jobs, never timers. `runa-rt run stop` ends a run and cancels its timers.
- **A failure no `try` catches in a timer's task fails the run**, as one in a handler does.
- **Time is the time the run's inputs arrived.** A program has no clock to read; a timer comes due, and a sleep ends, at the first input at or after its time, so a replay or a fork fires the same timers at the same points.
- **Waiting costs little.** A wait of up to 50 seconds is waited out inside the hook, with no agent turn. A longer one is handed to the agent, which holds it with `runa-rt wait` and takes one short turn every nine minutes until the time comes. An agent left idle (its turn ended, nobody talking to it) runs a timer that came due only at its next turn's end.

## Writing them well

- **`Sleep` for "give it time"**: a deploy to settle, CI to start, a rate limit to clear. Prefer a `while` that checks with `Sh` and sleeps between rounds to one long sleep that guesses:

  ```python
  while MaxRounds(20) and not Sh("gh run view --exit-status"):
      Sleep(60)
  ```

- **`Every` for watching, `After` for a reminder or a deadline.** Keep the `Timer` of an `Every` and `Cancel` it once what it watches is settled; an `Every` never cancelled keeps the run, and its agent, alive.
- **Keep a timer's task short and self-contained.** It interrupts whatever the program is doing between two turns, so it should check, act and return, not start a long piece of work the main task does not expect.
- **Pass what the task needs as arguments.** The task sees its parameters and globals only, copied when the timer was set; to see later state, have it read it again (`Sh`, `Ask`).

## What runa-cc refuses

| Code | When |
|---|---|
| RL0044 | A call instead of what to call: `After(5, check("ci"))` runs `check` now |
| RL0140 | Seconds that are not a number, or the task before the seconds: `After(check, 5)` |
| RL0141 | Seconds written as a constant below 0 (`Sleep`, `After`) or below 1 (`Every`) |
| RL0139 | `Cancel` of something that is not a `Timer` |
| RL0105, RL0119 | A task the module cannot call, a handler, or arguments that do not fit the task |
| RL0031, RL0051, RL0136 | `After` or `Every` in an f-string's braces or a `when=`, in a comprehension, or in a global |

`Sleep` and `Cancel` stand only as statements. A `while` whose body sleeps or sets a timer is bounded to 100 rounds, or `MaxRounds(n)`, as one with a step is. At run time, seconds below 0, not finite, over a year, or below 1 for `Every` raise `ValueError`; seconds that are not a number, and `Cancel` of what is not a `Timer`, raise `TypeError`. A `Timer` shows as `Timer('t1')`.
