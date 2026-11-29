# Values

Every value is **one of five kinds**: text, a list of text, a yes or no answer, a command result, or a job.

<div class="rl-scene" data-scene="values"></div>

Here is an example that makes the agent gather four kinds of value before it reviews a branch.

```runa
task review
  let branch = "fix-login"
  let files = ask list "Which files does {branch} change?"
  let ready = ask "Is {branch} ready to merge?"
  let tests = sh "make test"
  do "Review {branch}. The tests printed: {tests.out}"
```
