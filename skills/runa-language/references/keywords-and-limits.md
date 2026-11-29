# Keywords and limits

## Keywords

`rule` `on` `task` `start` `let` `do` `ask` `list` `text` `sh` `if` `elif` `else` `for` `in` `while` `max` `break` `continue` `run` `return` `warn` `fail` `defer` `async` `wait` `not` `and` `or` `is` `empty` `contains` `true` `false`

Keywords are reserved: no task, parameter or variable may be named one.

Events: `start` `edit` `command` `prompt` `idle`.

## Limits

| | |
|---|---|
| program length | 100,000 characters |
| `while` rounds | 100 by default, 10,000 at most |
| an unanswered `ask` | asked again at the next three turns, then an error |
| a `sh` command | ten minutes |
