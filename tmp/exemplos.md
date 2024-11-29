## exemplos de uso

### Cenário 1: Registro de um Agente de Diagnóstico Médico

Imagine um agente especializado em diagnósticos médicos que utiliza uma ontologia médica para interpretar sintomas e fornecer diagnósticos preliminares.

```dial
DEFINE AGENT "Dr.Diagnose"
    IN HUB "HealthHub"
    CAPABILITIES ["Diagnose", "Symptom Analysis"]
    ONTOLOGIES ["MedicalOntology"]
    TOPIC "health/diagnosis"
```

### Cenário 2: Consulta de Hubs com Capacidade de Processamento de Linguagem Natural

Um sistema precisa encontrar hubs que possuam agentes com capacidade de processamento de linguagem natural (PLN) para interpretar textos médicos.

```dial
QUERY HUBS
    WHERE CAPABILITIES CONTAINS "Natural Language Processing"
    RETURN ["HubID", "Endpoint"]
```

### Cenário 3: Delegação de Tarefa de Diagnóstico a um Agente
Após encontrar o hub e o agente desejado, o sistema delega a tarefa de diagnóstico.

```dial
COMMAND TO AGENT "Dr.Diagnose"
    TASK "Diagnose"
    DETAILS {
        "patient_id": "12345",
        "symptoms": "febre, tosse, dor de cabeça"
    }
```

### Cenário 4: Consulta de Parâmetros para uma Tarefa de Triagem
Um sistema de triagem médica precisa saber quais parâmetros são necessários para realizar a triagem de um paciente.

```dial
QUERY PARAMETERS
    FOR TASK "Triage"
    FROM ONTOLOGY "MedicalOntology"
    RETURN ["Parameter", "Type", "Required"]
```

### Cenário 5: Exploração de Relações em uma Ontologia de Logística
Uma empresa de logística deseja consultar as relações entre os conceitos de "caminhão" e "carga" em sua ontologia.

```dial
QUERY CONTEXT
    FOR ENTITY "Truck"
    FROM ONTOLOGY "LogisticsOntology"
    RETURN ["Relation", "RelatedEntity", "Constraints"]
```

### Cenário 6: Solicitação de Ajuda para Preencher Parâmetros
Um usuário precisa de ajuda para entender quais informações são necessárias para solicitar um diagnóstico médico.

```dial
HELP WITH TASK "Diagnose"
    FROM ONTOLOGY "MedicalOntology"
```

### Cenário 7: Consulta Complexa com Condições
Um sistema de gerenciamento de estoque precisa encontrar agentes que estejam disponíveis e que possuam capacidade de "reabastecimento" e que estejam localizados no "Hub de São Paulo".

```dial
QUERY AGENTS
    WHERE STATUS = "Available" 
      AND CAPABILITIES CONTAINS "Reabastecimento" 
      AND LOCATION = "Hub de São Paulo"
    RETURN ["AgentID", "MQTT_TOPIC"]
```

### Cenário 8:  Comando com Múltiplos Parâmetros

Um sistema de e-commerce envia um comando para um agente de recomendação de produtos com vários parâmetros.

```dial
COMMAND TO AGENT "RecommenderAgent"
    TASK "RecommendProducts"
    DETAILS { "user_id": "98765", "category": "Eletrônicos", "price_range": "100-500", "brand": "Samsung" }
```

### Cenário 9:  Definindo uma Ontologia

Definir a ontologia médica para ser utilizada pelos agentes.

```dial
DEFINE ONTOLOGY "MedicalOntology"
    ENDPOINT "http://ontologies.hospital.com/medical"
```

### Cenário 10:  Definindo um Hub

Definir um hub de saúde com capacidades de diagnóstico e tratamento.

```dial
DEFINE HUB "HealthHub"
    CAPABILITIES ["Diagnose", "Treatment", "Monitoring"]
    ONTOLOGIES ["MedicalOntology"]
    ENDPOINT "mqtt://health.hospital.com"
```

Esses exemplos ilustram como o DIAL pode ser usado em diferentes cenários para registrar entidades, consultar informações, delegar tarefas e interagir com ontologias. A sintaxe declarativa e a integração com a Web Semântica tornam o DIAL uma linguagem poderosa para construir aplicações inteligentes e distribuídas.
