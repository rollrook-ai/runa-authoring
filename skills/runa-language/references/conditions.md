# Conditions

A condition is what `if` and `while` test, and it **holds or does not**: an `ask` holds when the agent answers yes, a command when it exits 0, and `not`, `and` and `or` join them.

<div class="rl-scene" data-scene="conditions"></div>

Here is an example that makes the agent deploy only when the tests pass and the release notes are ready.

```runa
task ship
  let tests = sh "make test"
  if tests.ok and ask "Are the release notes ready?"
    do "Deploy the release."
```
