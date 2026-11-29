# Grammar

The syntax in one place. A block is an indented run of statements under the line that opens it.

```text
program     = { rule | handler | task | start | global } ;

rule        = "rule" text ;
handler     = "on" event [ text ] [ "if" condition ] NEWLINE block ;
event       = "start" | "edit" | "command" | "prompt" | "idle" ;
task        = "task" name [ "(" [ name { "," name } ] ")" ] NEWLINE block ;
start       = "start" name ;                   (* its parameters are given at launch *)
global      = "let" name "=" ( text | list ) ;

statement   = do | let | if | for | while | run | async | wait
            | "break" | "continue" | return | warn | fail | defer
            | rule | task ;                    (* rule and task: first level of a task only *)

do          = "do" text ;
let         = "let" name "=" ( value | run | async ) ;
if          = "if" condition NEWLINE block
              { "elif" condition NEWLINE block }
              [ "else" NEWLINE block ] ;
for         = "for" name "in" value NEWLINE block ;
while       = "while" condition [ "max" number ] NEWLINE block ;
run         = "run" call ;
async       = "async" "run" call ;
call        = name [ "(" [ value { "," value } ] ")" ] ;
wait        = "wait" { name } ;
return      = "return" [ value ] ;
warn        = "warn" text ;
fail        = "fail" text ;
defer       = "defer" ( do | run | NEWLINE block ) ;

value       = text | list | reference
            | "ask" [ "list" | "text" ] text
            | "sh" text ;
list        = "[" [ text { "," text } ] "]" ;
reference   = name [ "." name ] ;

condition   = term { "or" term } ;
term        = factor { "and" factor } ;
factor      = "not" factor | "(" condition ")" | test ;
test        = "true" | "false"
            | "sh" text [ "contains" text ]
            | value [ "is" "empty" | "==" text | "!=" text | "contains" text ] ;

text        = '"' … '"' | '"""' … '"""' ;
name        = letter_or_underscore { letter | digit | "_" | "-" } ;
```
