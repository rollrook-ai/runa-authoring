# Grammar

The grammar is Python 3.12's, as far as Runa's subset goes, and its tokens are Python's: blocks open with `:` and indentation, brackets join lines, and strings take the prefixes `r` and `f`. What Python has and Runa refuses still parses, so it is refused by name, with its code, rather than as a syntax error.

```text
module      = [ docstring ] { top_level } ;
top_level   = import | global | task | handler | rule | start ;

import      = "import" dotted [ "as" NAME ]
            | "from" { "." } [ dotted ] "import" NAME [ "as" NAME ] { "," NAME [ "as" NAME ] } ;
global      = NAME [ ":" annotation ] "=" expression ;      (* computed by the compiler *)
task        = "def" NAME "(" [ params ] ")" [ "->" annotation ] ":" block ;
handler     = decorator NEWLINE task ;                      (* a task with no parameters *)
decorator   = "@" ( "OnStart" | "OnEdit" | "OnCommand" | "OnPrompt" | "OnIdle" )
              [ "(" [ STRING ] [ "," ] [ "when" "=" expression ] ")" ] ;
rule        = "Rule" "(" expression ")" ;
start       = "Start" "(" NAME ")" ;                         (* the entry module only *)
params      = param { "," param } ;
param       = NAME [ ":" annotation ] [ "=" expression ] ;

block       = NEWLINE INDENT { statement } DEDENT ;
statement   = if | for | while | try | inner_task | defer_block
            | assignment | expression | "pass" | "break" | "continue"
            | "return" [ expression ] | "raise" [ expression [ "from" expression ] ] ;
inner_task  = task ;                                         (* first level of a task, before its steps *)
defer_block = "@Defer" NEWLINE "def" NAME "(" ")" ":" block ;
if          = "if" expression ":" block { "elif" expression ":" block } [ "else" ":" block ] ;
for         = "for" targets "in" expression ":" block ;
while       = "while" [ "MaxRounds" "(" ( NUMBER | NAME ) ")" "and" ] expression ":" block ;
try         = "try" ":" block { "except" [ expression [ "as" NAME ] ] ":" block }
              [ "else" ":" block ] [ "finally" ":" block ] ;
assignment  = targets [ ":" annotation ] "=" expression
            | target ( "+=" | "-=" | "*=" | "/=" | "//=" | "%=" | "**=" ) expression ;

expression  = disjunction [ "if" disjunction "else" expression ] ;
disjunction = conjunction { "or" conjunction } ;
conjunction = inversion { "and" inversion } ;
inversion   = "not" inversion | comparison ;
comparison  = sum { ( "==" | "!=" | "<" | "<=" | ">" | ">=" | "in" | "not" "in" | "is" [ "not" ] ) sum } ;
sum         = term { ( "+" | "-" ) term } ;
term        = factor { ( "*" | "/" | "//" | "%" ) factor } ;
factor      = ( "-" | "+" ) factor | power ;
power       = primary [ "**" factor ] ;
primary     = atom { "." NAME | "(" [ arguments ] ")" | "[" subscript "]" } ;
atom        = NAME | NUMBER | STRING | "None" | "True" | "False"
            | "(" [ expressions ] ")" | "[" [ expressions ] "]" | "{" [ entries ] "}"
            | "[" expression comprehension "]" | "{" entry comprehension "}" ;
comprehension = "for" targets "in" disjunction { "if" disjunction } { comprehension } ;
```

An agent turn is a call of a Runa name (`Do(…)`, `Ask(…)`), a task call is a call of a task's name, and both are expressions, so they stand wherever a value is read, outside an f-string's braces, a comprehension, a global and a default.
