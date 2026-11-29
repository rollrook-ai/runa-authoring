# on

`on` declares a **handler**, a block that runs **each time its event happens**.

<div class="rl-scene" data-scene="on"></div>

Here is an example that makes the agent run the tests each time it edits a file under src.

```runa
on edit "src/**"
  do "Run the tests."
```
