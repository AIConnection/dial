Nonterminals expr def_term sel_term.
Terminals define query command type where detail in id ids.
Rootsymbol expr.

expr -> define type id def_term  : {def, '$2', '$3', '$4'}.
expr -> query type id sel_term   : {sel, '$2', '$3', '$4'}.
expr -> command type id sel_term   : {sel, '$2', '$3', '$4'}.

def_term -> in type ids           : {in, '$2', '$3'}.
def_term -> in type id            : {in, '$2', '$3'}.

sel_term -> where type detail     : {detail, '$2', '$3'}.
