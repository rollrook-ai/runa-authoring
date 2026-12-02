# Execution model

## Who does what

| Who | Does |
|---|---|
| `runa-rt` | keeps where the program is and its variables, evaluates everything that needs no agent (assignments, operators, built-ins, `Sh`, branches, loops), and hands the agent the next step |
| **the agent** | carries out one `Do` per turn, and answers each `Ask` with a judgement and its reason |
| `roost` | checks the program when the cookbook is saved, and records the trace |

The agent does not run the program; it carries out the step it is handed. Python does not run it either: `runa-cc` compiles it, and `runa-rt` evaluates it.

## Steps and turns

A step is a `Do`, or one of the asks (`Ask`, `AskText`, `AskList`, `AskChoice`, `AskWindow`, `AskWindows`). `runa-rt` hands the agent a step as the agent finishes a turn, and the step ends when the agent finishes its next turn. Everything between two steps (assignments, computation, commands, branches, loops) runs at once, without the agent.

Steps happen **between the agent's turns**, never inside one.

Only the agent is not deterministic. Everything else is evaluated the same way every time, and what a command printed or a window query found is recorded, so a run can be replayed and forked exactly. That is why Runa has no `random`, `time` or file reading of its own: use `Sh`, or ask the agent.

## A program's life in a session

1. **Saved.** `roost` checks the program when the cookbook is saved, and refuses one with a fault, with the line, column and code of each.
2. **Loaded.** When the cookbook is loaded into a session, the entry module's top-level `Rule`s are told to the agent, the `@OnStart` handlers run, then the task `Start` names, its parameters holding the values the run was launched with. The run's prompt, which the program reads as `prompt`, is the text given at launch (`runa-rt run start --prompt` or `--prompt-file`, or `RUNA_RT_PROMPT`) or by the debugger before the run begins; otherwise it is the first prompt the user submits before the run begins, and empty when none comes. Once the run has begun its prompt is fixed, and later prompts only set off `@OnPrompt` handlers. When the program never reads `prompt`, `runa-rt` tells the agent the prompt once, so the words are not lost.
3. **Moved on by the session.** The session's hooks move the program on:

| As | `runa-rt` |
|---|---|
| the user's prompt arrives | queues the `@OnPrompt` handlers |
| the agent edits a file or runs a command | queues the `@OnEdit` and `@OnCommand` handlers |
| the agent finishes a turn | takes the step it was on as done, runs what needs no agent and any handler due, and hands the agent the next step |
| the run has no step left to hand the agent | queues the `@OnIdle` handlers |

4. **Idle.** With nothing left, the run waits until a handler is set off again.

A handler that fires while a task is running runs before the task's next step; then the task goes on where it was.

## Frames

Each task or handler that is running has a frame: where it is, its variables, the defers it has kept and the jobs it has started. A call of a task pushes a frame, its parameters holding copies of the arguments; the frame is popped as the task ends, handing back a copy of what it returns. A task that fails ends its frame after its defers run, and its caller fails in turn unless a `try` catches it ([try](/runa/try)). [`runa-gdb`](/runa/debugging) shows the frames.
