# Grammar

The syntax in one place. A Runa module is Python 3.12, as far as Runa's subset goes: Python's tokens, indentation, expressions and statements, with Runa's own constructs written as calls and decorators of names imported from `runa`. What Python has and Runa refuses still parses, and is refused by name with what to write instead. `runa-cc-grammar.md` is the full grammar.

```text
module      = [ docstring ] { import | rule | handler | task | start | global } ;

import      = "from runa import" names | "import runa" [ "as" name ]
            | "from typing import" names
            | "import" dotted [ "as" name ] | "from" { "." } [ dotted ] "import" names ;
rule        = "Rule(" text ")" ;
handler     = "@" event [ "(" [ text ] [ "," ] [ "when=" expression ] ")" ] NEWLINE
              "def" name "():" block ;
event       = "OnStart" | "OnEdit" | "OnCommand" | "OnPrompt" | "OnIdle" ;
task        = "def" name "(" [ param { "," param } ] ")" [ "->" type ] ":" block ;
param       = name [ ":" type ] [ "=" constant ] ;
start       = "Start(" name ")" ;
global      = name [ ":" type ] "=" constant | name "= Skill(" text ")" ;

statement   = expression | assignment | if | for | while | try
            | "break" | "continue" | "pass" | return | raise
            | rule | task | block_defer ;            (* rule and task: first level of a task, first *)

assignment  = target ( "=" | ":" type "=" | augop ) expression ;
if          = "if" expression ":" block { "elif" expression ":" block } [ "else:" block ] ;
for         = "for" targets "in" expression ":" block ;
while       = "while" [ "MaxRounds(" number ") and" ] expression ":" block ;
try         = "try:" block { "except" [ kinds [ "as" name ] ] ":" block }
              [ "else:" block ] [ "finally:" block ] ;
return      = "return" [ expression ] ;
raise       = "raise" [ expression [ "from" expression ] ] ;
block_defer = "@Defer" NEWLINE "def" name "():" block ;

step        = "Do(" text [ ", on=" windows ] ")"
            | ( "Ask" | "AskText" | "AskList" ) "(" text [ ", on=" windows ] ")"
            | "AskChoice(" text "," options ")"
            | ( "AskWindow" | "AskWindows" ) "(" text [ ", among=" windows ] ")"
            | "Sh(" text ")" | "GetWindows(" app ")" | "GetWindow(" app [ ", title=" text ] ")"
            | "StageWindows()"
            | name "(" [ arguments ] ")"                       (* a task call *)
            | "Async(" name { "," argument } ")" | "Wait(" { job } ")"
            | "Defer(" ( "Do" | "Warn" | "print" | "Sh" | name ) { "," argument } ")"
            | "Warn(" text ")" | "Fail(" text ")" | "print(" values ")" ;

text        = '"…"' | "'…'" | '"""…"""' | 'f"…"' | 'r"…"' ;   (* only f-strings fill in {…} *)
name        = ( letter | "_" ) { letter | digit | "_" } ;
