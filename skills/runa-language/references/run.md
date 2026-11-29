# run

`run` runs another task with the **arguments** it is given, **then comes back** to the statement after it, bringing back the value the task returns.

<div class="rl-scene" data-scene="run"></div>

Here is an example that makes the agent write the notes for version 2.4 before it tags the release with them.

```runa
task release
  let notes = run changelog("2.4")
  do "Tag version 2.4 with these notes: {notes}"

task changelog(version)
  let notes = ask text "What changed in {version}?"
  return notes
```
