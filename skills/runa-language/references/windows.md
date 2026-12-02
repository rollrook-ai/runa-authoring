# Windows

A program can **pick windows on screen and hand them to the agent** for a step: the agent then sees them and acts on them through its harness's computer use, deciding every click and key itself.

| Call | Gives |
|---|---|
| `GetWindows(app)` | `list[Window]`: the app's windows, front to back, `[]` when there are none |
| `GetWindow(app, title=…)` | `Window \| None`: the frontmost window of the app whose title holds `title`, in any case, or the frontmost one |
| `StageWindows()` | `list[Window]`: the windows RollRook's stage manages, in stage order |
| `AskWindow(question, among=…)` | `Window \| None`: the one the agent picks, with its reason, or `None` when none fits |
| `AskWindows(question, among=…)` | `list[Window]`: those the agent picks |

The first three take no turn of the agent and are recorded in the trace; `AskWindow` and `AskWindows` are each a turn.

- `app` is the name the Dock shows, or a bundle id. `among=` takes a list of windows; without it, the agent picks among every window on screen.
- `on=`, on `Do` and every ask, takes a window or a list of them, and gives the agent computer use on exactly those for that step. Without it, a step has no computer use. A `Window | None` has to be narrowed before it is given to `on=` (RL0053).
- A window is a handle, not a snapshot: `.app` and `.title` are as they were when it was picked, and one closed before its step raises a `Failure` that names it. Two windows are equal when they are the same window.
- **Actions that cannot be undone are confirmed by the user** in RollRook as the run goes: sending, deleting, paying, submitting. A refusal raises `Failure("the user declined: …")`, and the language has no way around it.
- The window calls need RollRook on the machine of the run; elsewhere they raise `Failure("no window host here")`.

Here is an example that has the agent find the chat with Alice, draft a reply without sending it, and send it only once it answers what she asked.

```runa
from runa import Ask, AskWindow, Do, Fail, GetWindows


def reply_to_alice() -> None:
    chats = GetWindows("WeChat")
    if not chats:
        Fail("WeChat has no window open")
    alice = AskWindow("Which is the chat with Alice?", among=chats)
    if alice is None:
        Fail("no chat with Alice is open")
    Do("Read the latest messages and type a short reply, but do not send it.", on=alice)
    if Ask("Does the reply answer what she asked?", on=alice):
        Do("Send the reply.", on=alice)
```
