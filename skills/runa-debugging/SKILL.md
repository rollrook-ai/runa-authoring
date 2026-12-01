---
name: runa-debugging
description: Debug how an agent follows a Runa cookbook, its control flow with runa-gdb and its data flow by asking a copy of the agent what it knows at a step, and iterate on the cookbook run after run until it does what it should. Use when the user asks why an agent did or did not follow a cookbook, wants one debugged or iterated on, or debugs one in RollRook beside you.
---

# Debug a cookbook

A run can go wrong two ways. **Control flow**: it took the wrong path, because an `Ask` was too vague, a branch was missing, a `Sh` checked the wrong thing or a failure propagated where it should have been caught. **Data flow**: it reached the right step, but the agent did not have what the step needed, or had it in a form it could not use. runa-gdb shows the first; asking a copy of the agent shows the second.

## Debug it

1. Start a session under the debugger by proposing it: `rook-client propose spawn <rook> --cwd <dir> --cookbook <id> --debug --role "..." "<first prompt>"`. The user starts it with one click; it reports itself like any session.
2. Drive it directly, as the debugger lets you on such a session (and only on one under runa-gdb):
   - `rook-client gdb inspect <agent>`: where the run is, each thread's frames and variables, what each waits on, breakpoints, the latest events with every answer and its reason.
   - `rook-client gdb break <agent> <line>` (or `ask`, or `on <event> [pattern]`), `watch <agent> <name>`, `delete`, `clear`, `info`; `step`, `next`, `finish`, `continue`, `pause`; `backtrace`, `print <agent> <name>`.
   - `rook-client gdb set <agent> <name> <python literal>` to try another value; `rook-client gdb answer <agent> <json>` to answer a question in the agent's place and see where the other branch leads.
3. Read the agent's side with `rook-client agent tail <agent>` beside the run's events: did each `Do` step get done as written, did each answer match what the agent saw, does its reason hold?
4. A session in use mode shows its run too: `rook-client gdb inspect <agent>` works on any session; the other commands only on one under the debugger.

## What to report and change

Say, line by line, where the run went as the cookbook meant and where it did not, quoting the answer and reason that took it there. When the rules were at fault (an `Ask` too vague to judge, a missing branch, a `Do` doing two things, a check that should be `Sh`, an answer free text where it should be an `AskChoice`), change the cookbook's source and say what you changed and why. When the agent was at fault against clear rules, say so and suggest the message that would set it right.

## A run the user debugs in RollRook

When the user debugs a cookbook from its editor in RollRook, work that run with the `cookbook_` tools rather than `rook-client gdb`; they reach it however it runs, in a terminal on a rook or on this Mac's windows:

- `cookbook_debug_status <cookbook>`: the program with line numbers as roost holds it, and where the run stands: status, line, what it waits on, frames and variables, breakpoints, the latest events with every answer and its reason. `wait_seconds` waits first until it stops or ends; `context: true` adds the end of the agent's own context window there, what it was told and did, which is where a wrong answer usually comes from.
- `cookbook_debug <cookbook> <command> [arguments]`: `break <line>`, `clear <line>`, `step`, `next`, `finish`, `continue`, `pause`, `answer <text>` in the agent's place, `set <name> <value>`, the value a Python literal (`"2.4.1"`, `3`, `["a", "b"]`).
- `cookbook_edit <cookbook> start_line end_line new_lines summary`: change those lines of the program and save it. It is checked with runa-cc first.
- `cookbook_debug_start <cookbook> [args]`: a fresh debug run, where the user last ran it, stopped before its first statement.
- `cookbook_ask_agent <cookbook> <question> [fresh]`: ask a copy of the run's agent, made where the run stands, what it knows. The run and the agent are untouched, so it needs no approval; a follow-up goes on in the same copy unless `fresh`. The user sees your questions and the answers in their debugger.

The user works the same run in the editor at the same time: read the status again before acting on it, and never undo what they did. Each command, edit and run waits on the user's approval unless they allowed this cookbook for the conversation; when they decline, say what you would have done and ask.

## Data flow: what the agent has at a step

A step can go wrong with the control flow right: the agent reached the right line but did not have what the step needed, or had it in a form it could not use. Find out by asking the agent itself, not by guessing from its context:

1. Put a breakpoint on the line before the step that went wrong (`cookbook_debug break <line>`), run to it, and let it stop.
2. Ask a copy of the agent with `cookbook_ask_agent`, one question at a time, following up on what it says:
   - What do you know now that this step needs, and where did each thing come from (a step, an answer, a file, a command, or a guess)?
   - What would you need to do the next step well that you were not given?
   - What were you handed that you do not need for it?
3. Read the answers against the program: a value the agent lacks needs carrying to it (a variable assigned earlier and named in the step's f-string as `{name}`, a parameter of the task, an `Ask` that gets it, or a `Sh` that reads it); a value it guessed needs a step that checks it; text it does not need comes out of the step or its rules.
4. Change the program with `cookbook_edit`, run again to the same breakpoint, and ask the same question again: the answer should now name where the value came from. Say what the agent lacked, what you changed, and what it answers now.

Use the agent's answers, not your reading of its context, as the evidence, and quote them.

## Iterate on a cookbook

Asked to iterate on a cookbook until it does something, at most some rounds, loop:

1. `cookbook_debug_status` with `wait_seconds` until the run stops; set breakpoints where the doubt is, then `continue`, reading it again each time it stops, until it ends, fails or goes wrong.
2. Find why, from the events and the agent's context: an `Ask` too vague, a missing branch, a `Do` that does two things, a `Sh` that checks the wrong thing, a failure that was not caught or was caught and lost, a value that reached the agent wrong. When the run took the right path but a step came out wrong, stop before it and ask the agent what it had, as the data flow section says.
3. Fix the program with `cookbook_edit`, the smallest change that fixes it.
4. `cookbook_debug_start` a fresh run and go back to 1.

After each round, say in one or two lines what went wrong and what you changed. Stop as soon as a run meets the goal, or the rounds run out, and sum up: the runs, what each found, the changes made, and what is left. Never change the goal to meet it.
