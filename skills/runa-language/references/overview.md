# Runa

Runa is a **programming language runtime for agent workflows**. A program in it is the procedure an agent follows, the rules it keeps and what it does when something happens, written with its branches and loops in plain sight. Runa was called RookLang before. A program is written in Python's syntax, each module valid Python 3.12, but it is never run by Python.

The program is run by `runa-rt`, not by the agent. `runa-rt` carries it out line by line: it hands the agent each step to do, stops at each condition for the agent to judge it and say why, and keeps a trace of every step and judgement.

<div class="rl-scene" data-scene="runtime"></div>

## Why a language

Told in prose, an agent has to hold the whole procedure in its head. On a long job it skips a step, goes round on one, or forgets to clean up, and afterwards nobody can tell why. Written in Runa, the procedure is a program: `runa-rt` keeps the order, and the agent only does the steps and the judging. Each example below takes its names from `runa` (`from runa import Ask, Do`), as every module does.

<div class="rl-scene" data-scene="why"></div>

<div class="rl-translate">

<div data-habit="if / else" data-say="If the tests pass, tag the release. Otherwise, fix them." data-run='[[1, "ask", "Do the tests pass? no: 2 tests fail in auth"], [3, "branch", "else"], [4, "do", "Fix the failing tests."], [4, "done", "release ends"]]'></div>

```python
def release():
    if Ask("Do the tests pass?"):
        Do("Tag the release.")
    else:
        Do("Fix the failing tests.")
```

<div data-habit="for / while" data-say="Keep fixing tests until nothing fails." data-run='[[1, "ask", "Does a test still fail? yes: auth.spec"], [2, "do", "Fix the next failing test."], [1, "round", "round 2"], [1, "ask", "Does a test still fail? yes: cart.spec"], [2, "do", "Fix the next failing test."], [1, "ask", "Does a test still fail? no: all 212 pass"], [1, "done", "fix ends"]]'></div>

```python
def fix():
    while Ask("Does a test still fail?"):
        Do("Fix the next failing test.")
```

<div data-habit="async" data-say="Have a subagent run the tests while you write the notes." data-run='[[1, "job", "tests started in a subagent"], [2, "do", "Write the release notes."], [3, "wait", "waiting for tests"], [3, "job", "tests done: 212 passed"], [4, "do", "Post 212 passed."]]'></div>

```python
def ship():
    tests_job = Async(tests)
    Do("Write the release notes.")
    Wait(tests_job)
    Do(f"Post {tests_job.result}.")

def tests() -> str:
    return AskText("How did the tests go?")
```

<div data-habit="defer" data-say="Cut a branch and build it, and delete the branch at the end, even if it fails." data-run='[[1, "defer", "kept for the end"], [2, "do", "Cut tmp-release and build it."], [3, "fail", "release fails: the build broke"], [1, "defer", "Delete tmp-release."]]'></div>

```python
def release():
    Defer(Do, "Delete tmp-release.")
    Do("Cut tmp-release and build it.")
    Fail("the build broke")
```

</div>

## The toolchain

Runa's toolchain has four parts:

- **runa-cc**, the compiler. It checks a program and reports every error with its line and column, then compiles it to **runa-bin**: a versioned JSON form of the program's control flow, with a map back to its source lines. The runa-bin format and its library live here too. RollRook, roost and the VS Code extension all check cookbooks with it.
- **runa-rt**, the runtime. It runs a runa-bin program beside an agent: it hands the agent each step, asks it each judgement, and writes every step and answer to an append-only log, from which a run can be replayed, forked or compared. It is also rook, the host side: the tmux sessions agents run in, their hooks, and the link to roost.
- **runa-gdb**, the debugger. It drives runa-rt to stop a run at a line or a judgement, step it, inspect and change its values, and fork and compare runs, on this machine or through roost.
- **runa-vscode**, the extension for Visual Studio Code. It highlights programs, checks them as you type with runa-cc built to WebAssembly, and debugs runs through runa-gdb.

A program goes through them in that order: runa-cc turns its source into runa-bin, runa-rt runs the runa-bin with an agent, and runa-gdb attaches to the run in runa-rt. They were called rookcc, rookrt and rook-gdb before. The VS Code extension puts runa-cc and runa-gdb in the editor.

runa-rt, runa-gdb and runa-cc install together with

```sh
curl -fsSL https://rollrook.com/install.sh | bash
```
