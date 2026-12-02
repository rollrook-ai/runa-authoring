---
name: runa-language
description: "The Runa language that cookbooks are written in, a subset of Python's syntax with Runa's meaning: its steps, values and types, scoping, failures, defers, jobs, timers, calls to RollRook, handlers, skills, modules and imports, with the full reference beside it. Use before writing or changing any .runa file, and whenever runa-cc refuses one and the fault's meaning is not obvious."
---

# Runa

A Runa program drives a code agent step by step: runa-rt hands it each `Do` step, asks it each `Ask` question and keeps the answer with its reason, runs each `Sh` command itself, computes everything else at once, and logs all of it. A cookbook is a directory with `cookbook.toml` and one or more `.runa` modules. Every module is valid Python 3.12, so editors and formatters read it as Python, but it is never run by Python: runa-cc compiles it and runa-rt runs it.

## A program at a glance

```python
from runa import Ask, AskList, Defer, Do, Fail, Failure, MaxRounds, OnEdit, Rule, Sh, Skill, Start, Warn
from checks import tests_pass                       # another module's task, called as if it were this one's

triage = Skill("./skills/issue-triage")              # a folder holding a SKILL.md, inside the cookbook
LABELS = ["bug", "regression"]                       # a global: a constant the compiler computes

Rule("Talk to the user in Chinese.")                # told as the run starts; a module's own rules hold for its tasks


@OnEdit("src/**", when=not subject.endswith(".md"))  # after the agent edits a matching file
def test_on_edit():
    check = Sh("make test")                         # check.ok, check.out, check.code
    if not check.ok:
        Do(f"The tests fail:\n{check.out}\nFix them.")


def fix_issues(repo: str) -> bool:                   # its parameters take the run's arguments
    Defer(Do, f"Tell the user what was fixed in {repo}.")   # runs as the task ends, however it ends
    issues = AskList(f"Following {triage}, which {' or '.join(LABELS)} issues are open in {repo}?")
    for issue in issues:
        if not Ask(f"Does {issue} reproduce here?"):
            Do(f"Note why {issue} does not reproduce.")
            continue
        try:
            fix(issue)
        except Failure as failure:                  # a failure propagates until something catches it
            Warn(f"{issue} is not fixed: {failure}")
    return tests_pass(repo)


def fix(issue: str) -> None:
    Do(f"Fix {issue}.")
    while MaxRounds(3) and not Sh("make test"):
        Do(f"The tests fail; fix them without undoing the fix for {issue}.")
    if not Sh("make test"):
        Fail(f"the tests still fail after fixing {issue}")
    Do(f"Commit the fix for {issue}.")


Start(fix_issues)
```

- **Names.** Runa's names are PascalCase and imported from `runa` (`from runa import Do`, or `import runa as R`); a Runa name used without its import is refused. Lowercase names are Python's built-ins (`len`, `range`, `sorted`…, no import) or the cookbook's own. `prompt` (the words the run started with), `error` (in a block defer), `agent` (`.model`, `.harness`) and `subject` (in a handler) are read without an import.
- **Steps.** Each agent turn is a call: `Do(text)`; `Ask(text)` gives a `bool`, its reason kept in the trace; `AskText` a `str`; `AskList` a `list[str]`; `AskChoice(question, options)` one of the options, asked again until it is; `AskWindow` / `AskWindows` windows the agent picks. `Sh(command)` runs without the agent and gives a `ShResult` (`.ok`, `.out`, `.code`, true when `.ok`); a non-zero exit does not fail. An ask whose answer is not used is refused (RL0036).
- **Tasks.** `def` is a task, and a plain call runs it and gives what it returns; a call may stand wherever a value is read, but not inside an f-string's braces, a comprehension, a global or a default. Arguments and results are copied across tasks. Annotations are optional and checked; a default must be a constant. An inner `def` stands at a task's first level before its other statements and is not a closure. `Start(task)`, once, in the entry module, names the task the run starts; its parameters take the run's arguments, parsed by their annotations.
- **Text.** Only f-strings fill in: `f"Tag {version}"`, any expression in the braces that takes no step (RL0031), `{{` and `}}` for braces. In a plain string braces are literal, so shell and JSON stay as written; a plain string holding `{name}` of a variable in scope is warned of (RL0907). Triple-quoted text is dedented.
- **Computation** is Python's, done by runa-rt at once: `int`, `float`, `bool`, `None`, `str`, `list`, `dict`, `tuple`, operators, indexing and slicing, the common methods, list and dict comprehensions (no step inside one but `Async`, RL0051). Truth is Python's. `"x" in text` is a substring, `"x" in items` an equal item. No classes, `lambda`, sets, `with`, `global`, or imports of Python libraries: use `Sh`, or ask the agent.
- **Scope is Python's.** A name assigned anywhere in a task is local to the whole task; reading it where it may be unset is refused (RL0038), and so is a `for` variable after its loop (RL0039). A top-level assignment is a global constant, computed by the compiler, never changed (RL0137), and needing nothing of the run (RL0136).
- **Control.** `if`/`elif`/`else`, `for`, `while`, `break`, `continue`, `pass`. A `while` that takes a step runs at most 100 rounds, or `n` with `MaxRounds(n)` as the first operand of its condition's `and`; one that only computes needs no limit.
- **Failure propagates.** `Fail(text)` is `raise Failure(text)`; it, an unanswered ask and a runtime error (`KeyError`, `ValueError`…) end the task, run its defers, and fail its caller, until a `try … except Failure as failure` (or a kind, `except KeyError`) catches it or the run ends failed. A bare `except:` is refused (RL0043). `Warn(text)` shows a warning and goes on; `print(…)` writes a line to the trace; neither reaches the agent.
- **Defer.** `Defer(Do, "…")` keeps one call of `Do`, `Warn`, `print`, `Sh` or a task, its arguments read now; a `def` decorated `@Defer` keeps a block that reads the task's variables as they are when it runs, and `error`, why the task ended (`""` when it did not fail). Defers run as the task ends, the last kept first. `Defer(Do("…"))` would do it now and is refused (RL0044).
- **Jobs.** `job = Async(task, *args)` starts the task in a subagent; `Wait(job)` waits for it, `Wait()` for every job the task started. `job.result` is what it returned, and raises if it failed; `job.error` is its failure's message. A failed job does not fail its starter.
- **Timers.** `Sleep(seconds)` pauses the task with no agent turn. `t = After(seconds, task, *args)` runs the task once later, `Every(seconds, task, *args)` again and again (at least 1 second apart), both in the session's agent between its turns, and give a `Timer`; `Cancel(t)` stops one. Seconds come first (RL0140). A run stays alive while a timer is pending, so cancel every `Every`. See `references/timers.md`.
- **RollRook.** `from rollrook import Notify, AskUser, ListEvents, ListMail, ReadMail` posts a notification, asks the user and waits for the answer, and reads the calendars and mail, read-only, through RollRook on the Mac of the run, with no agent turn; elsewhere each raises `Failure("no RollRook here")`. Keep each call in a variable, as `Sh`. See `references/rollrook.md`.
- **Handlers** are parameterless `def`s decorated `@OnStart`, `@OnEdit("<glob>")`, `@OnCommand("<glob>")`, `@OnPrompt`, `@OnPrompt("<glob>")` or `@OnIdle`, each with an optional `when=` tested each time the event happens. They read what set them off as `subject` and cannot be called.
- **Rules.** `Rule(text)` at the top level holds for the session (for another module's tasks when that module is not the entry); in a task, before its first other statement, it holds while the task runs.
- **Skills.** A skill is a global `design = Skill("./skills/frontend-design")`, the path relative to the module's file, a folder inside the cookbook holding a `SKILL.md` (RL0131, RL0132, RL0133). A step names it to the agent with `{design}` in an f-string; other modules may import it. `@design` in text is plain text (RL0909), and `cookbook.toml` has no `[skills]` table (RL0134).
- **Modules.** `import a.b [as x]` (call `x.task()`, read `x.GLOBAL`), `from a.b import t, g as h`, relative `from .m import t` and `from ..m import t`, all at the top level. Module names are paths from the cookbook root, `/` read as `.`. A module imports only `runa`, `rollrook`, `typing` and the cookbook's modules and dependencies. Cycles are fine.

## How to write it well

- One action per `Do`, in the imperative. A check a command can settle is `Sh`; one that needs judgement is `Ask`; an answer that must be one of a few words is `AskChoice`.
- Carry a value to the step that needs it: assign it, pass it as a parameter, name it in the step's f-string. A value the agent has to remember is a value it can lose.
- Compute what can be computed: count, compare, index and format in the program, not by asking the agent.
- Let a failure propagate unless the program can go on without what failed; catch it there with `except Failure`, and say what was lost with `Warn`.
- Split a long program along its own seams into modules (prepare, the loop, the report); keep a module's rules and skills with its tasks.
- Rules state what holds throughout, not steps.

## The reference

`references/` holds every page of the language reference (`overview.md`, `grammar.md`, one page per statement, `names.md`, `values.md`, `execution-model.md`, debugging pages) and runa-cc's own docs: `runa-cc-python-syntax.md`, the language's design, construct by construct, with what Python reads differently and what is refused; `runa-cc-grammar.md` for what parses; `runa-cc-modules.md` for cookbooks, imports and skills; `runa-cc-diagnostics.md` for every fault code; `runa-cc-language-notes.md` for what runa-cc decides where the design is silent; `runa-cc-outline.md` for the outline. `timers.md` covers `Sleep`, `After`, `Every` and `Cancel`: how they run, when to use them, and what is refused. `rollrook.md` covers `Notify`, `AskUser`, `ListEvents`, `ListMail` and `ReadMail`: what each gives, their records, and when to use them. Read the page for a construct before using it in a way you have not seen work.
