Nonterminals expr in_term val clause bool.
Terminals define query command task detail details type where return comp in prop id ids cond int float.
Rootsymbol expr.

expr -> define type id in_term                     : {def, '$2', '$3', '$4'}.
expr -> query type where clause return ids         : {sel, '$2', '$4', {ret, '$6'}}.
expr -> query type in_term where clause return ids : {sel, '$2', '$3', '$5', {ret, '$7'}}.
expr -> command type id task id detail details     : {cmd, '$2', '$3', '$5', '$7'}.

in_term -> in type id  : {in, '$2', '$3'}.
in_term -> in type ids : {in, '$2', '$3'}.

clause -> prop comp val      : {where, '$1', '$2', '$3'}.
clause -> prop comp val bool : {where, '$1', '$2', '$3', '$4'}.

bool -> cond clause : {'$1', '$2'}.

val -> id    : '$1'.
val -> ids   : '$1'.
val -> int   : '$1'.
val -> float : '$1'.
