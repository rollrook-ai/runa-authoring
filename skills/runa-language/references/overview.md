# Runa

Runa is a **programming language runtime for agent workflows**. A program in it is the procedure an agent follows, the rules it keeps and what it does when something happens, written with its branches and loops in plain sight. Runa was called RookLang before.

A program is written in **Python's syntax**: every Runa module is valid Python 3.12, so editors, highlighters and formatters work on it as they do on Python. It is never run by Python, though. Runa is a subset of Python with a meaning of its own where an agent is involved: a PascalCase name such as `Do` or `Ask`, imported from `runa`, is a turn of the agent or a declaration the compiler reads, and everything lowercase is ordinary computation.

The program is run by `runa-rt`, not by the agent. `runa-rt` carries it out line by line: it hands the agent each step to do, stops at each condition for the agent to judge it and say why, and keeps a trace of every step and judgement.

<div class="rl-scene" data-scene="runtime"></div>

## Why a language

Told in prose, an agent has to hold the whole procedure in its head. On a long job it skips a step, goes round on one, or forgets to clean up, and afterwards nobody can tell why. Written in Runa, the procedure is a program: `runa-rt` keeps the order, and the agent only does the steps and the judging.

<div class="rl-scene" data-scene="why"></div>

<div class="rl-translate">

<div data-habit="if / else" data-say="If the tests pass, tag the release. Otherwise, fix them." data-run='[[4, "ask", "Do the tests pass? no: 2 tests fail in auth"], [6, "branch", "else"], [7, "do", "Fix the failing tests."], [7, "done", "release ends"]]'></div>

```runa
from runa import Ask, Do


def release():
    if Ask("Do the tests pass?"):
        Do("Tag the release.")
    else:
        Do("Fix the failing tests.")
```

<div data-habit="for / while" data-say="Keep fixing tests until nothing fails." data-run='[[4, "ask", "Does a test still fail? yes: auth.spec"], [5, "do", "Fix the next failing test."], [4, "round", "round 2"], [4, "ask", "Does a test still fail? yes: cart.spec"], [5, "do", "Fix the next failing test."], [4, "ask", "Does a test still fail? no: all 212 pass"], [4, "done", "fix ends"]]'></div>

```runa
from runa import Ask, Do


def fix():
    while Ask("Does a test still fail?"):
        Do("Fix the next failing test.")
```

<div data-habit="Async" data-say="Have a subagent run the tests while you write the notes." data-run='[[4, "job", "tests started in a subagent"], [5, "do", "Write the release notes."], [6, "wait", "waiting for tests"], [6, "job", "tests done: 212 passed"], [7, "do", "Post 212 passed."]]'></div>

```runa
from runa import AskText, Async, Do, Wait


def ship():
    job = Async(tests)
    Do("Write the release notes.")
    Wait(job)
    Do(f"Post {job.result}.")


def tests() -> str:
    return AskText("How did the tests go?")
```

<div data-habit="Defer" data-say="Cut a branch and build it, and delete the branch at the end, even if it fails." data-run='[[4, "defer", "kept for the end"], [5, "do", "Cut tmp-release and build it."], [6, "fail", "release fails: the build broke"], [4, "defer", "Delete tmp-release."]]'></div>

```runa
from runa import Defer, Do, Fail


def release():
    Defer(Do, "Delete tmp-release.")
    Do("Cut tmp-release and build it.")
    Fail("the build broke")
```

</div>

## The toolchain

Runa's toolchain has four parts:

- **runa-cc**, the compiler. It parses a program as Python, checks it against Runa's subset and its types, and reports every error with its line, column and code, then compiles it to **runa-bin**: a versioned JSON form of the program's control flow and expressions, with a map back to its source lines. The runa-bin format and its library live here too. RollRook, roost and the VS Code extension all check cookbooks with it.
- **runa-rt**, the runtime. It runs a runa-bin program beside an agent: it hands the agent each step, asks it each judgement, evaluates everything in between, and writes every step and answer to an append-only log, from which a run can be replayed, forked or compared. It is also rook, the host side: the tmux sessions agents run in, their hooks, and the link to roost.
- **runa-gdb**, the debugger. It drives runa-rt to stop a run at a line or a judgement, step it, inspect and change its values, and fork and compare runs, on this machine or through roost.
- **runa-vscode**, the extension for Visual Studio Code. It highlights programs, checks them as you type with runa-cc built to WebAssembly, and debugs runs through runa-gdb.

A program goes through them in that order: runa-cc turns its source into runa-bin, runa-rt runs the runa-bin with an agent, and runa-gdb attaches to the run in runa-rt. They were called rookcc, rookrt and rook-gdb before. The VS Code extension puts runa-cc and runa-gdb in the editor.

runa-rt, runa-gdb and runa-cc install together with

```sh
curl -fsSL https://rollrook.com/install.sh | bash
```
