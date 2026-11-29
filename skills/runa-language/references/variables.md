# Variables and scope

`let` gives a value **a name**: at the top level a read-only **global** that every task and handler can read, and inside a task a **local** that lasts to the end of its block, is seen by that task alone, and may shadow a global.

<div class="rl-scene" data-scene="variables"></div>

Here is an example that makes the agent tag a release with the version it is asked for.

```runa
let repo = "web-app"

task release
  let version = ask text "Which version is this release?"
  do "Tag {repo} as {version} and push the tag."
```
