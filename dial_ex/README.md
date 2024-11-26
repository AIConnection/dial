# DIAL - Mono repo

Repositório de código fonte dos projetos que compõem a linguagem DIAL e toda sua arquitetura. 

## A linguagem ⚗️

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

## A evolução 🧬

A linguagem DIAL pode ser projetada para permitir a adição de sintaxe dinamicamente.

Essa capacidade tornaria o DIAL mais flexível e adaptável a novos domínios e requisitos, sem a necessidade de modificar a especificação principal da linguagem.

Existem algumas abordagens para implementar essa funcionalidade:

1. Extensões por meio de Ontologias:

 * As ontologias poderiam definir não apenas os conceitos e relações do domínio, mas também novos comandos, parâmetros e tipos de dados.
 * O servidor DIAL ou os agentes poderiam consultar as ontologias para descobrir e interpretar dinamicamente essas extensões.
 * Exemplo: Uma ontologia médica poderia definir um novo comando DIAGNOSTICAR com parâmetros específicos para sintomas e histórico do paciente.

2. Módulos e Plugins:

 * Permitir que desenvolvedores criem módulos ou plugins que adicionem novas funcionalidades ao DIAL.
 * Esses módulos poderiam definir novos comandos, funções e tipos de dados, além de fornecer a lógica para processá-los.
 * O servidor DIAL poderia carregar e gerenciar esses módulos dinamicamente.
 * Exemplo: Um módulo para análise financeira poderia adicionar comandos para calcular indicadores e realizar previsões.

3. Metaprogramação:

 * Incorporar recursos de metaprogramação na linguagem DIAL, permitindo que os próprios agentes modifiquem a sintaxe e o comportamento da linguagem em tempo de execução.
 * Essa abordagem seria mais complexa, mas ofereceria maior flexibilidade.
 * Exemplo: Um agente poderia criar um novo comando para automatizar uma tarefa específica, definindo seus parâmetros e a lógica de execução.

4. LLMs para Interpretação Dinâmica:

 * Os LLMs poderiam ser utilizados para interpretar e processar instruções DIAL com sintaxe não definida previamente.
 * O LLM poderia usar seu conhecimento geral e as informações contextuais para inferir o significado da instrução e gerar o código ou ações correspondentes.
 * Exemplo: Um usuário poderia escrever uma instrução em linguagem natural, como "Encontre um agente que saiba sobre doenças cardíacas e peça para ele analisar o histórico do paciente", e o LLM traduziria essa instrução para comandos DIAL específicos.

**Benefícios da Sintaxe Dinâmica:**

 * Extensibilidade: Adaptação a novos domínios e requisitos sem modificar a especificação principal.
 * Flexibilidade: Permite que os agentes personalizem a linguagem de acordo com suas necessidades.
 * Inovação: Facilita a criação de novas funcionalidades e a experimentação com diferentes abordagens.
 * Manutenibilidade: Simplifica a atualização e a evolução da linguagem.
Desafios:
 * Complexidade: A implementação de sintaxe dinâmica pode aumentar a complexidade do sistema.
 * Segurança: É importante garantir que a adição de sintaxe dinâmica não comprometa a segurança do sistema.
 * Consistência: Manter a consistência da linguagem e evitar conflitos entre diferentes extensões.
 * Interpretação: Garantir que os agentes e LLMs interpretem corretamente a sintaxe dinâmica.
Considerações:
 * É importante definir mecanismos de controle e validação para garantir que as extensões dinâmicas sejam consistentes com a semântica da linguagem DIAL.
 * A documentação da linguagem deve ser clara e completa para que os desenvolvedores possam criar e utilizar extensões de forma eficaz.
 * É crucial avaliar cuidadosamente os benefícios e desafios antes de implementar a sintaxe dinâmica, considerando as necessidades específicas da aplicação.

**Conclusão:**

A adição de sintaxe dinâmica à linguagem DIAL pode trazer grande flexibilidade e extensibilidade, permitindo que a linguagem evolua e se adapte a novos cenários.

Com uma implementação cuidadosa e mecanismos de controle adequados, essa funcionalidade pode ser uma ferramenta poderosa para criar aplicações inteligentes e inovadoras.
