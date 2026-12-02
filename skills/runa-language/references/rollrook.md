# RollRook

`rollrook` is Runa's second built-in module, beside `runa`: what RollRook, on the Mac of the run, does for a program without the agent. It tells the user something, asks the user, and reads their mail and calendars, read-only. Its calls need a runa-cc that writes runa-bin 6 and a runa-rt that runs it, as timers do; a program that uses neither is still written as runa-bin 5. Import its names as you import `runa`'s:

```python
from rollrook import AskUser, ListEvents, ListMail, Notify, ReadMail
import rollrook            # then rollrook.Notify(…)
```

| Function | Gives | Waits on |
|---|---|---|
| `Notify(title, body="", level="info")` | `None`; a notification in RollRook. `level` is `"info"`, `"warning"` or `"error"`. A statement of its own | nothing |
| `AskUser(question, choices=None)` | `str`: the user's answer; with `choices` (a `list[str]`), one of them, typed `Literal[…]` when the choices are known before the run | **the user**, however long |
| `ListEvents(days=1)` | `list[dict[str, str]]`: the events from the start of today for `days` days (1 to 366), by start | nothing |
| `ListMail(query=None, limit=20, unread=False)` | `list[dict[str, str]]`: messages newest first, at most `limit` (1 to 200), matching `query` in the subject, sender or opening, only unread with `unread=True`; junk and trash left out | nothing |
| `ReadMail(id)` | `dict[str, str]`: one message whole, by a `ListMail` record's `id` | nothing |

Records are plain `dict[str, str]`; a missing key raises `KeyError`, so use `.get` for one that may be empty.

| Record | Keys |
|---|---|
| event (`ListEvents`) | `id`, `title`, `start`, `end`, `location`, `calendar`, `notes` |
| message (`ListMail`) | `id`, `account`, `from` (`Name <address>`), `subject`, `date`, `snippet` |
| message (`ReadMail`) | `id`, `account`, `from`, `to`, `cc`, `subject`, `date`, `body` |

Times are ISO 8601 in the Mac's time zone (`2026-12-02T09:30:00+08:00`); an all-day event's `start` and `end` are its first and last days (`2026-12-02`).

```python
from runa import Do, Failure, Start
from rollrook import AskUser, ListMail, Notify, ReadMail

def reply_to_newest() -> None:
    unread = ListMail(unread=True, limit=5)
    if not unread:
        Notify("Inbox clear")
        return
    first = ReadMail(unread[0]["id"])
    try:
        tone = AskUser(f"Reply to {first['from']} how?", choices=["short", "warm", "skip"])
    except Failure:
        return
    if tone == "skip":
        return
    Do(f"Draft a {tone} reply to this mail, but do not send it: {first['body']}")
    Notify("Draft ready", first["subject"])

Start(reply_to_newest)
```

## What to keep in mind

- **No agent turn.** These calls are work outside the program, like `Sh`: keep each in a variable, never inside f-string braces (RL0031), a comprehension (RL0051) or a global (RL0136).
- **They need RollRook on the machine of the run.** Elsewhere, and while RollRook is not running, every call raises `Failure("no RollRook here")`. A program that may run on another machine wraps them in `try … except Failure`.
- **`AskUser` waits on the user, not the agent.** RollRook shows the question with the cookbook's name; a user who skips it raises `Failure("the user declined to answer")`, and stopping the run takes the question back. Ask the user only what the agent cannot decide; ask the agent with `Ask`/`AskText`/`AskChoice` otherwise.
- **Read-only mail.** RollRook reads only the accounts the user allowed it; nothing here sends, moves or deletes mail. Drafting and sending stay with the agent and the user.
- **Replay and fork** give every call the answer the run recorded, so a fork never asks the user again.
- Arguments go by position or keyword; a wrong type, an unknown keyword, or a `level` that is none of the three is refused by runa-cc (RL0053, RL0119). A wrong module is named: `from runa import Notify` is refused with "Notify is rollrook's".
