<p align="center">
  <a href="https://fvideen.com.br"><img src="./logo/logo250x250.png" alt="Logo" height=170></a>
</p>
<p align="center">
    <img src="https://img.shields.io/github/stars/AIConnection/dial" alt="stars">
    <a href="./BENCH.md"><img src="https://img.shields.io/static/v1?label=speed&message=fast&color=success" alt="DIAL speed" /></a>
</p>

<div align="center">
  <a href="./CONTRIBUTING.md">Contribuindo</a>
  <span>&nbsp;&nbsp;•&nbsp;&nbsp;</span>
  <a href="./CODE_OF_CONDUCT.md">Código de Conduta</a>
  <span>&nbsp;&nbsp;•&nbsp;&nbsp;</span>
  <a href="./REPORTING.md">Reportando</a>
  <span>&nbsp;&nbsp;•&nbsp;&nbsp;</span>
  <a href="https://github.com/AIConnection/dial/issues/new">Issues</a>
  <span>&nbsp;&nbsp;•&nbsp;&nbsp;</span>
<a href="https://github.com/AIConnection/dial/releases/tag/canary">Canary</a>
  <br />
</div>

### [Read the docs →](./tmp/brainstorm.md)

**DIAL (Distributed Infraestructure Agent Language):** é um protocolo de linguagem declarativa para interação semântica em infraestruturas distribuídas com agentes inteligentes.
 
## O que é?

**DIAL** é um projeto open-source que pretende atender:

1. Descoberta de agentes, capacidades e parâmetros em sistemas federados.
2. Interação com ontologias para inferência semântica e validação.
3. Coordenação de tarefas entre hubs e agentes especializados.
4. Integração simplificada para humanos, sistemas e LLMs.

## Instalando

... WIP

## Atualizando

... WIP

## Exemplos

### Registro de Agentes e Capacidades

Agente de transporte se registrando no Hub de Logística:

```dial
DEFINE AGENT "TransportAgentA" 
IN HUB       "LogisticsHub" 
CAPABILITY   ["Transport", "Route Optimization"] 
ONTOLOGY     ["LogisticsOntology"] 
TOPIC        "logistics/transport-agent-a"
```

Esse comando:

- Registra o agente no Hub de Logística.
- Especifica suas capacidades e ontologias utilizadas.
- Define seu tópico MQTT para comunicação.

### Descoberta de Capacidades

O Hub de Saúde consulta o Serviço de Registro Global para encontrar hubs especializados em logística:

```dial
QUERY HUB
IN AGENT ["Agent01", "Agent02"]
WHERE capability CONTAINS "Transport" 
RETURN ["HubID", "Endpoint", "Capability"]
```

Resposta do Serviço de Registro Global:

```json
[ 
    {
        "HubID": "LogisticsHub",
        "Endpoint": "mqtt://global/logistics",
        "Capability": ["Transport", "Delivery Scheduling"]
    }
]
```

### Localizar Agentes

Após descobrir o Hub de Logística, o Hub de Saúde consulta para identificar agentes disponíveis:

```dial
SELECT AGENT 
IN HUB "LogisticsHub" 
WHERE STATUS = "Available" AND CAPABILITIES CONTAINS "Transport" 
RETURN ["AgentID", "MQTT_TOPIC"]
```

Resposta:

```json
[
    {
        "AgentID": "TransportAgentA",
        "MQTT_TOPIC": "logistics/transport-agent-a"
    }
]
```

### Envio de Comando para um Agente

Após identificar o agente, o Hub de Saúde delega a tarefa de entrega:

```dial
COMMAND AGENT "TransportAgentA" 
TASK "Delivery" 
DETAILS {
    "pickup_location": "Pharmacy X",
    "delivery_location": "Hospital Y",
    "deadline": "2024-11-24 14:00"
}
```

Resposta do agente via MQTT:

```json
{
    "AgentID": "TransportAgentA",
    "Status": "Accepted", "TaskID": "12345"
}
```

### Consulta de Ontologias

O Hub de Logística consulta a LogisticsOntology para obter relações entre "veículo" e "carga":

```dial
QUERY ONTOLOGY "LogisticsOntology" 
IN HUB ["Hub01", "Hub02"]
WHERE subject = "Vehicle" AND relation = "CanCarry" 
RETURN ["Object", "Capacity"]
```

Resposta da ontologia:

```json
[
    {
        "Object": "SmallPackage",
        "Capacity": "20kg"
    },
    {
        "Object": "LargeCargo",
        "Capacity": "1000kg"
    }
]

```

## Proposta

É realmente interessante como explorar a integração de diferentes tecnologias para criar uma solução robusta e inteligente!

A ideia de usar a Web Semântica em conjunto com BPM, Agentes Inteligentes, LLM e MQTT e outros protocolos é promissora e abre um leque de possibilidades para desenvolver aplicações mais eficientes e adaptáveis.

**Hipótese inicial:** Sim, você pode integrar a Web Semântica e BPM para representar dados, relações, ações e estado de uma aplicação. A Web Semântica, com suas tecnologias como RDF e OWL, permite uma representação rica e estruturada dos dados, enquanto o BPM, com a notação BPMN, possibilita a modelagem dos processos e fluxos de trabalho.

**Pontos fortes da proposta:**

* **Representação semântica dos dados:** A utilização de ontologias e vocabulários permite que a aplicação compreenda o significado dos dados e seus relacionamentos, tornando-a mais inteligente e capaz de tomar decisões mais eficazes.
* **Modelagem de processos com BPMN:** A notação BPMN oferece uma forma visual e padronizada de representar os processos de negócio, facilitando a comunicação e a colaboração entre as partes interessadas.
* **Integração com agentes inteligentes:** Os agentes inteligentes podem atuar como "cérebros" da aplicação, utilizando a Web Semântica para interpretar o contexto e o BPM para executar as ações necessárias.
* **Incorporação de LLMs:** Os LLMs podem ser utilizados para processar linguagem natural, extrair informações relevantes e auxiliar na tomada de decisão dos agentes.
* **Comunicação eficiente com MQTT:** O protocolo MQTT permite uma comunicação leve e escalável entre os agentes, ideal para ambientes distribuídos e em tempo real.
* **Hub centralizado:** A utilização de um hub central para gerenciar as capacidades e ontologias dos agentes facilita a colaboração e a interoperabilidade entre diferentes partes do sistema.
* **Hubs especializados:** A possibilidade de ter hubs especializados em diferentes domínios aumenta a escalabilidade e a modularidade do sistema.
* **Linguagem DIAL:** A criação de uma linguagem como o DIAL oferece uma forma estruturada e compreensível para interagir com a infraestrutura, facilitando a descoberta de recursos, a delegação de tarefas e a consulta de ontologias.

**Considerações adicionais:**

* **Complexidade da implementação:** A integração de todas essas tecnologias pode ser complexa e demandar um esforço significativo de desenvolvimento. É importante avaliar cuidadosamente os recursos e ferramentas disponíveis para garantir o sucesso da implementação.
* **Escalabilidade e desempenho:** Em sistemas de larga escala, é crucial garantir que a arquitetura seja escalável e que o desempenho seja adequado, especialmente com a utilização de LLMs e processamento semântico.
* **Segurança e privacidade:** A proteção dos dados e a garantia da privacidade são aspectos críticos, especialmente em aplicações que lidam com informações sensíveis. É importante implementar mecanismos de segurança robustos e seguir as melhores práticas de privacidade.

**Próximos passos:**

* **Desenvolver um protótipo:** Criar um protótipo funcional para testar a integração das diferentes tecnologias e validar a viabilidade da solução.
* **Definir casos de uso específicos:** Identificar casos de uso concretos onde a solução proposta pode ser aplicada e demonstrar seus benefícios.
* **Avaliar ferramentas e frameworks:** Pesquisar e selecionar as ferramentas e frameworks mais adequados para cada componente da arquitetura.
* **Criar uma especificação detalhada do DIAL:** Formalizar a linguagem DIAL, definindo sua sintaxe, semântica e regras de interação.

**Conclusão:**

A visão de integrar Web Semântica, BPM, agentes inteligentes, LLM e MQTT, entre outros protocolos, é inovadora e tem potencial para criar aplicações inteligentes e adaptáveis. 

Esta abordagem pode trazer benefícios significativos em diversos cenários, desde a automação de processos até a gestão de recursos complexos.

**Lembre-se:**

* A Web Semântica e o BPM são tecnologias complementares que, juntas, permitem uma representação rica e poderosa dos dados e processos.
* Os agentes inteligentes e os LLMs são ferramentas poderosas para criar aplicações mais inteligentes e autônomas.
* O MQTT é um protocolo eficiente para comunicação em tempo real em ambientes distribuídos.
    * Considerar outros protocolos TCP, HTTP, REST, WS, GRPC, FTP, BERT, ASN1, XML, PROTOBUF, etc.
* A utilização de um hub central e hubs especializados facilita a colaboração e a escalabilidade do sistema.
* A linguagem DIAL oferece uma forma estruturada e compreensível de interagir com a infraestrutura.

## Diretórios e Arquivos

- [NOTICE](./NOTICE): Arquivo contendo todas as restrições de licenças que utlizamos em nosso código fonte ou em bibliotecas terceiras.
- [HEADER](./HEADER): Arquivo que contém o cabeçalho da licença p/ incluir nos arquivos código fonte do projeto.
- [dial_ex](./dial_ex/README.md): Projeto Elixir/Erlang Umbrella, onde podemos encontrar projetos ref. à implementação da linguagem DIAL.

## Links

- Intro
    - [Código de Conduta](./CODE_OF_CONDUCT.md)
    - [Contribuindo](./CONTRIBUTING.md)
    - [Reportando](./REPORTING.md)
    - [Política](./POLICY.md)
    - [Licença](./LICENSE)
