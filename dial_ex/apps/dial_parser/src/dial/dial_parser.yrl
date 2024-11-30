Nonterminals expr def_expr def_in sel_expr sel_in sel_for sel_from sel_ret clause clause_bool val.
Terminals define query command agent agents hub hubs context parameters ontologies ontology 
          task capabilities entity host topic endpoint where from for in logic prop comp 
          int dec return details json string strings.
Rootsymbol expr.

expr -> def_expr : '$1'.
expr -> sel_expr : '$1'.
expr -> def_expr capabilities strings : {'$1', '$3'}.
expr -> command agent string task string details json : {cmd, agent, '$3', {task, '$5'}, {json, to_json('$7')}}.

def_expr -> define def_in : '$2'.
sel_expr -> query sel_in  : '$2'.

sel_in -> hubs sel_ret                : {sel, hub, '$2'}.
sel_in -> agents sel_from sel_ret     : {sel, agent, '$2', '$3'}.
sel_in -> ontologies sel_from sel_ret : {sel, owl, '$2', '$3'}.
sel_in -> context sel_for sel_ret     : {sel, cxt, '$2', '$3'}.
sel_in -> parameters sel_for sel_ret  : {sel, prop, '$2', '$3'}.

def_in -> hub string in host string                                    : {def, hub, '$2', {in, host, '$5'}}.
def_in -> ontology string in endpoint string                           : {def, owl, '$2', {in, endpoint, '$5'}}.
def_in -> agent string in hub string capabilities strings topic string : {def, agent, '$2', {in, hub, '$5'}, {cap, '$7'}, {top, '$9'}}.

sel_for -> for task string sel_from    : {for, task, '$3', '$4'}.
sel_for -> for entity string sel_from  : {for, hub, '$3',  '$4'}.

sel_from -> from ontology string    : {from, owl, '$3'}.
sel_from -> from ontologies strings : {from, owl, '$3'}.
sel_from -> from hub string         : {from, hub, '$3'}.
sel_from -> from hubs strings       : {from, hub, '$3'}.

sel_ret -> where clause return strings : {clause, '$2', {ret, '$4'}}.

clause -> prop comp val             : {'$1', '$2', '$3'}.
clause -> prop comp val clause_bool : {'$1', '$2', '$3', '$4'}.

clause_bool -> logic clause         : {'$1', '$2'}.

val -> string  : '$1'.
val -> strings : '$1'.
val -> int     : '$1'.
val -> dec     : '$1'.

Erlang code.

to_json({json, _, V}) -> 
  json:decode(list_to_binary(V)).
