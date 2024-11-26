# DIAL - Mono repo

Repositório de código fonte dos projetos que compõem a linguagem DIAL e toda sua arquitetura. 

## A linguagem 

A linguagem DIAL utiliza a notação BNF (Backus-Naur Form) localizado no arquivo `dial.ebnf`. Essa notação é comumente usada para descrever a sintaxe de linguagens de programação e protocolos.
Gramática Livre de Contexto para DIAL (BNF).

**Observações:**
 * Os símbolos < e > delimitam elementos não-terminais da gramática.
 * Os símbolos ::= significam "pode ser definido como".
 * O símbolo | representa alternativas.
 * O símbolo ? indica que o elemento é opcional.
 * O símbolo * indica que o elemento pode se repetir zero ou mais vezes.
 * Os elementos entre aspas duplas (") são literais.
 * Os elementos <string>, <identificador>, <letra>, <digito>, <numero> e <caractere> representam conjuntos de caracteres válidos.
 * A gramática não inclui todos os tipos de dados e operadores possíveis, mas pode ser facilmente estendida para suportá-los.

**Exemplo de uso da gramática:**

A instrução DIAL a seguir:

```sql
DEFINE AGENT "AgentA"
IN HUB "HubA"
CAPABILITIES ["Capability1", "Capability2"]
ONTOLOGIES ["OntologyA"]
MQTT_TOPIC "agent/AgentA"
```

Pode ser derivada da seguinte forma:

```bnf
<instrucao> ::= <define>
<define> ::= "DEFINE" <tipo_entidade> <nome_entidade> <propriedades>
<tipo_entidade> ::= "AGENT"
<nome_entidade> ::= '"' "AgentA" '"'
<propriedades> ::= <propriedade> <propriedades>
<propriedade> ::= "IN" <nome_entidade>
<nome_entidade> ::= '"' "HubA" '"'
<propriedades> ::= <propriedade> <propriedades>
<propriedade> ::= "CAPABILITIES" "[" <lista_capacidades> "]"
<lista_capacidades> ::= <string> "," <lista_capacidades>
<string> ::= '"' "Capability1" '"'
<lista_capacidades> ::= <string>
<string> ::= '"' "Capability2" '"'
<propriedades> ::= <propriedade>
<propriedade> ::= "ONTOLOGIES" "[" <lista_ontologias> "]"
<lista_ontologias> ::= <string>
<string> ::= '"' "OntologyA" '"'
<propriedades> ::= <propriedade>
<propriedade> ::= "MQTT_TOPIC" <string>
<string> ::= '"' "agent/AgentA" '"'
```

Essa gramática fornece uma base sólida para o desenvolvimento de parsers e interpretadores para a linguagem DIAL. Ela garante que as instruções sejam escritas de forma consistente e permite a análise sintática para validar a estrutura e o significado dos comandos.
