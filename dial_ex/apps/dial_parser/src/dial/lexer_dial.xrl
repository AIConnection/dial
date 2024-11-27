Definitions.

O	= [0-7]
D	= [0-9]
H	= [0-9a-fA-F]
U	= [A-Z]
L	= [a-z]
A	= ({U}|{L}|{D}|_|@)
WS	= ([\000-\s]|%.*)
LBK = [[].
RBK = []].
LB = [\n{|{|{\n].
RB = [\n}|}|}\n].
CM = [,].
CL = [:].

Rules.

% DIAL tokens
{U}+ : Atom = list_to_existing_atom(string:to_lower(TokenChars)),
      {token, case reserved_word(Atom) of
        true  -> {Atom, TokenLine};
        false -> case typed_word(Atom) of
          true  -> {type, TokenLine, Atom};
          false -> {atom, TokenLine, TokenChars}
        end
      end}.

\{.*\}                         : {token, {details, TokenLine, TokenChars}}.
% \".*\":\s\".*\"                : {token, {detail, TokenLine, TokenChars}}.
\[\".*\"+\]                    : {token, {ids, TokenLine, TokenChars}}.
\".*\"                         : {token, {id, TokenLine, TokenChars}}.

% Alphabet
{A}+                                : {token, {word, TokenLine, TokenChars}}.
% Floats
{D}+\.{D}+((E|e)(\+|\-)?{D}+)?      : {token,{float,TokenLine,list_to_float(TokenChars)}}.

% Integers
{D}+	                            : {token, {integer, TokenLine, list_to_integer(TokenChars)}}.

% Expressions
EQUALS|==                           : {token, {'==', TokenLine}}.
NOT_EQUALS|!==                      : {token, {'/=', TokenLine}}.
GT|>                                : {token, {'>', TokenLine}}.
LT|<                                : {token, {'<', TokenLine}}.
GTE|<=                              : {token, {'>=', TokenLine}}.
LTE|<=                              : {token, {'<=', TokenLine}}.
AND|&&                              : {token, {'and', TokenLine}}.
OR|\|\|                             : {token, {'or', TokenLine}}.

% Spaces
{WS}+		                        : skip_token.

% Comment
#+.*                                : skip_token.

% Tabs, spaces, end line
[\s\n\r\t]+                         : skip_token.

Erlang code.

-export([reserved_word/1]).

-define(TYPES, [
    agent, 
    task, 
    hub
]).

-define(TOKENS, [
    define, 
    command, 
    query, 
    ontology,
    capability, 
    topic, 
    where, 
    return, 
    detail,
    contain,
    in,
    help
]).

%% reserved_word(Atom) -> Bool
%%   return 'true' if Atom is an Erlang reserved word, else 'false'.

reserved_word(V) -> lists:member(V, ?TOKENS).

typed_word(V) -> lists:member(V, ?TYPES).
