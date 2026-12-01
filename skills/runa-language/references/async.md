# Async and Wait

`Async(task, *args)` starts a task with its arguments **beside the one running**, in a subagent, and goes on at once with its `Job`; `Wait(job)` waits for it to end, and the job's `result` is **the value the task returns**. A failed job does not fail the task that started it: `job.error` holds its message, and reading `job.result` raises its failure.

<div class="rl-scene" data-scene="async"></div>

Here is an example that makes the agent write the changelog while a subagent runs the tests of `web-app`, then tell the user what the tests found.

```python
from runa import AskText, Async, Do, Wait

def ship():
    tests_job = Async(tests, "web-app")
    Do("Write the changelog while the tests run.")
    Wait(tests_job)
    Do(f"Tell the user the tests say: {tests_job.result}")

def tests(repo: str) -> str:
    found = AskText(f"Run every test in {repo}. What did they show?")
    return found
```
