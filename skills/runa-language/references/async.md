# async and wait

`async run` starts a task with its arguments **beside the one running**, in a subagent, and goes on at once; `wait` waits for it to end, and the job's `result` is **the value the task returns**.

<div class="rl-scene" data-scene="async"></div>

Here is an example that makes the agent write the changelog while a subagent runs the tests of `web-app`, then tell the user what the tests found.

```runa
task ship
  let tests = async run tests("web-app")
  do "Write the changelog while the tests run."
  wait tests
  do "Tell the user the tests say: {tests.result}"

task tests(repo)
  let found = ask text "Run every test in {repo}. What did they show?"
  return found
```
