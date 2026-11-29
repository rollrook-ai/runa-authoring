---
name: runa-language
description: The Runa language that cookbooks are written in, its statements, values, scoping, modules and imports, with the full reference beside it. Use before writing or changing any .runa file, and whenever runa-cc refuses one and the fault's meaning is not obvious.
---

# Runa

A Runa program drives a code agent step by step: runa-rt hands it each `do` step, asks it each `ask` question and keeps the answer with its reason, runs each `sh` command itself, and logs all of it. A cookbook is a directory with `cookbook.toml` and one or more `.runa` modules.

## A program at a glance

```
from checks import tests_pass               # another module's task, run as if it were this one's

rule "Talk to the user in Chinese."          # told as the run starts; a module's own rules hold for its tasks
on edit "src/**"                              # after the agent edits a matching file
  let check = sh "make test"                  # check.ok, check.out, check.code
  if not check.ok
    do "The tests fail:\n{check.out}\nFix them."
task fix_issues(repo)
  let issues = ask list "Which issues are open in {repo}?"
  for issue in issues
    if ask "Does {issue} reproduce here?"
      do "Fix {issue}, then commit."
    else
      do "Note why {issue} does not reproduce."
  let ok = run tests_pass(repo)
  return ok
start fix_issues
```

- Statements: `do`, `let`, `if`/`elif`/`else`, `for x in`, `while <cond> max <n>`, `run <task>(args)`, `async run` and `wait`, `break`, `continue`, `return [value]`, `warn "<text>"`, `fail "<reason>"`, `defer`.
- Values: text (`"…"`, `"""…"""`), lists, `ask` (yes/no), `ask list`, `ask text`, `sh`, variables and `name.field`. `{name}` in text reads a variable; `\{` is a brace.
- Conditions: `not`, `and`, `or`, `is empty`, `==`, `!=`, `contains`.
- Scope is Go's: a top-level `let` is a global, read everywhere, never written; a task sees its parameters and its own locals, never its caller's. Rules and globals name only globals and `agent`.
- Handlers: `on start`, `on edit "<glob>"`, `on command "<glob>"`, `on prompt ["<text>"]`, `on idle`, each with an optional `if`.
- Modules: `import a.b [as x]` (run `x.task()`, read `{x.global}`), `from a.b import t, g as h`, relative `from .m import t` and `from ..m import t`. Module names are paths from the cookbook root, `/` read as `.`. Only the entry module (`entry` in cookbook.toml, `main.runa` by default) writes `start`. Cycles are fine.

## How to write it well

- One action per `do`, in the imperative. A check a command can settle is `sh`; one that needs judgement is `ask`.
- Carry a value to the step that needs it: bind it with `let`, pass it as a parameter, name it in the step's text. A value the agent has to remember is a value it can lose.
- Split a long program along its own seams into modules (prepare, the loop, the report); keep a module's rules with its tasks.
- Rules state what holds throughout, not steps.

## The reference

`references/` holds every page of the language reference (`overview.md`, `grammar.md`, one page per statement, `names.md`, `values.md`, `execution-model.md`, debugging pages) and runa-cc's own notes: `runa-cc-modules.md` for cookbooks and imports, `runa-cc-diagnostics.md` for every fault code, `runa-cc-language-notes.md` for what runa-cc decides where the pages are silent. Read the page for a construct before using it in a way you have not seen work.
