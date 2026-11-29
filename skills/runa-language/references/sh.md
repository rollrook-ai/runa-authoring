# sh

`sh` runs a command in the project **without the agent**, and keeps whether it worked and what it printed.

<div class="rl-scene" data-scene="sh"></div>

Here is an example that reads the recent commits with git, without the agent, then makes the agent write the release notes from them.

```runa
task notes
  let log = sh "git log --oneline"
  do "Write the notes from {log.out}."
```
