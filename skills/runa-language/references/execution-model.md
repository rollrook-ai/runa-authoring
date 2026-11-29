# Execution model

## Who does what

| Who | Does |
|---|---|
| `runa-rt` | keeps where the program is and its variables, runs everything that needs no agent (`let`, `sh`, branches, loops), and hands the agent the next step |
| **the agent** | carries out one `do` per turn, and answers each `ask` with a judgement and its reason |
| `roost` | parses the program when the cookbook is saved, and records the trace |

The agent does not run the program; it carries out the step it is handed.

## Steps and turns

A step is a `do`, or an `ask`. `runa-rt` hands the agent a step as the agent finishes a turn, and the step ends when the agent finishes its next turn. Everything between two steps (variables, commands, branches, loops) runs at once, without the agent.

Steps happen **between the agent's turns**, never inside one.

## A program's life in a session

1. **Saved.** `roost` parses the program when the cookbook is saved, and refuses one that does not parse, with the line and column of the fault.
2. **Loaded.** When the cookbook is loaded into a session, the top-level rules are told to the agent, the `on start` handlers run, then the `start` task, its parameters holding the values the run was launched with.
3. **Moved on by the session.** The session's hooks move the program on:

| As | `runa-rt` |
|---|---|
| the user's prompt arrives | queues the `on prompt` handlers |
| the agent edits a file or runs a command | queues the `on edit` and `on command` handlers |
| the agent finishes a turn | takes the step it was on as done, runs what needs no agent and any handler due, and hands the agent the next step |

4. **Idle.** With nothing left, the run waits until a handler is set off again.

A handler that fires while a task is running runs before the task's next step; then the task goes on where it was.

## Frames

Each task or handler that is running has a frame: where it is, its variables, the defers it has kept and the jobs it has started. `run` pushes a frame, its parameters holding the arguments; the frame is popped as the task ends, handing back what it returns. [`runa-gdb`](/runa/debugging) shows the frames.
