Nonterminals expr.
Terminals define type id.
Rootsymbol expr.

expr -> define type id          : {def, '$2', '$3'}.
