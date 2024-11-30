Definitions.

BRACK = \[[\s\n\r\t]*("[^"]*"\s*,*[\s\r\n\t]*)+[\s\n\r\t]*\]
BRACE = \{[\s\n\r\t]*("[^"]*"\s*:.*\s*,*[\s\r\n\t]*)+[\s\r\n\t]*\}
TERM  = ("[^"]*")
SIMBOL = ("|[|])

KEY   = (DEFINE|AGENT|HUB|ONTOLOGY|IN|CAPABILITIES|ONTOLOGIES|HOST|TOPIC|ENDPOINT|QUERY|HUBS|AGENTS|PARAMETERS|CONTEXT|FOR|TASK|ENTITY|FROM|WHERE|RETURN|COMMAND|DETAILS|HELP|WITH)
LOGIC = (AND|OR)
COMP  = (=!|=|[><]=?)
SYMB  = ([\[\]{},:])
D	  = [0-9]
U  	  = [A-Z]
L	  = [a-z]
A	  = ({U}|{L}|{D}|_|@)

Rules.
% float e int
{D}+\.{D}+((E|e)(\+|\-)?{D}+)? : {token, {dec, TokenLine, list_to_float(TokenChars)}}.
{D}+	                       : {token, {int, TokenLine, list_to_integer(TokenChars)}}.

% Dial Lang
{KEY}     : {token, {to_atom(TokenChars), TokenLine}}.
{COMP}    : {token, {comp, TokenLine, TokenChars}}.
{LOGIC}   : {token, {logic, TokenLine, to_atom(TokenChars)}}.
{TERM}    : %% Strip quotes
            S = lists:sublist(TokenChars, 2, TokenLen - 2),
            {token, {string, TokenLine, string_gen(S)}}.

% Expressions
EQUAL       : {token, {comp, TokenLine, "=="}}.
NOT_EQUAL   : {token, {comp, TokenLine, "!="}}.
GTE         : {token, {comp, TokenLine, ">="}}.
LTE         : {token, {comp, TokenLine, "<="}}.
GT          : {token, {comp, TokenLine, ">"}}.
LT          : {token, {comp, TokenLine, "<"}}.
CONTAIN     : {token, {comp, TokenLine, "=:="}}.
NOT_CONTAIN : {token, {comp, TokenLine, "!=:="}}.

% Props
{A}+      : {token, {prop, TokenLine, TokenChars}}.
{BRACE}   : {token, {json, TokenLine, TokenChars}}.
{BRACK}   : % Strip brackets
            S = lists:sublist(TokenChars, 2, TokenLen - 2),
            L = lists:map(fun(W) -> 
                    W1 = string:trim(W),
                    lists:sublist(W1, 2, string:length(W1) - 2) 
                end,
                string:tokens(S, ",")),
            {token, {strings, TokenLine, L}}.

% Symbols
{SYMB}                         : skip_token.

% Comments
#+.*                           : skip_token.

% Tabs, spaces, end of line
[\s\r\n\t]+                    : skip_token.

Erlang code.

-define(ATOMS,
        [define, query, command, help, hub, hubs, agent, agents, ontology, ontologies, 
        host, topic, endpoint, in, task, entity, capabilities, context, parameters, 
        where, for, from, return, details, with, and, or]).

to_atom(W) when is_list(W) ->
    list_to_existing_atom(string:to_lower(W)).

string_gen([$\\|Cs]) ->
    string_escape(Cs);
string_gen([C|Cs]) ->
    [C|string_gen(Cs)];
string_gen([]) -> [].

string_escape([O1,O2,O3|S]) when
  O1 >= $0, O1 =< $7, O2 >= $0, O2 =< $7, O3 >= $0, O3 =< $7 ->
    [(O1*8 + O2)*8 + O3 - 73*$0|string_gen(S)];
string_escape([$^,C|Cs]) ->
    [C band 31|string_gen(Cs)];
string_escape([C|Cs]) when C >= $\000, C =< $\s ->
    string_gen(Cs);
string_escape([C|Cs]) ->
    [escape_char(C)|string_gen(Cs)].

escape_char($n) -> $\n;				%\n = LF
escape_char($r) -> $\r;				%\r = CR
escape_char($t) -> $\t;				%\t = TAB
escape_char($v) -> $\v;				%\v = VT
escape_char($b) -> $\b;				%\b = BS
escape_char($f) -> $\f;				%\f = FF
escape_char($e) -> $\e;				%\e = ESC
escape_char($s) -> $\s;				%\s = SPC
escape_char($d) -> $\d;				%\d = DEL
escape_char(C) -> C.