# Asking the agent

A stopped run shows what its **program** knows. To learn what its **agent** knows, ask it. A cookbook works when each step finds what it needs in what the agent was told, so the quickest way to find a gap in its data flow is to stop where a step goes wrong and ask the agent what it had to go on.

Here is an example: a reply that came out vague. Stop the run before it is typed, and ask.

```runa
from runa import AskText, Do, Start


def reply(contact: str):
    Do(f"Read the latest messages from {contact}.")
    gist = AskText(f"In a sentence, what does {contact} want?")
    Do(f"Type a short reply to {contact}, who wants this: {gist}")


Start(reply)
```

With a breakpoint on the last line, ask what the agent knows about the person it is answering, and what it would need to do the step well. If it answers that it never learned the deadline the messages mentioned, the program dropped it: carry it into the step with a variable and `{deadline}` in its f-string, or ask for it.

## Two ways to ask

In RollRook, **Ask** beside the program of a debugged run offers both.

- **Ask a copy.** A copy of the agent's session, made where the run stands, answers. The run and the agent stay exactly as they were, so you can ask as often as you like, and a follow-up goes on in the same copy. The copy can read files but runs no commands and changes nothing.
- **Tell the agent.** While the run is stopped, the question goes into the agent's own session, and its answer stays in what it knows for the rest of the run. Use it to hand the agent something, as you would change a variable.

Once you have answers, **Improve the Cookbook** hands them to Raven, which proposes edits that carry the agent what it lacked and take out what it did not need, each shown as a change for you to accept.

## Under the hood

Asking a copy is one request of the debugger's protocol, `agentAsk`, which `runa-rt` answers on the agent's machine. It is sent like any other request; the copy's session comes back as `fork`, to send again with the next question.

```json
{"seq": 1, "type": "request", "command": "agentAsk",
 "arguments": {"question": "What do you know about the contact?"}}
```

```json
{"answer": "Only their name, from the step that read the messages.",
 "fork": "4f1c…", "harness": "claude"}
```

Copies are made of Claude Code sessions; a Codex agent can be told, not copied, for now. A copy takes up to five minutes to answer.
