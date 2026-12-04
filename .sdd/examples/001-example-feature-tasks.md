# Tasks \[ID\] --- \[Título da Feature\]

> **Tipo:** Template genérico para a etapa TASKS do SDD\
> **Instrução:** Gere este documento a partir de uma Specification
> aprovada e de um Plan aprovado. Adapte grupos e tarefas à solução
> real. Remova seções não aplicáveis, justificando quando necessário.\
> **Entradas obrigatórias:** Specification aprovada e Plan aprovado
> (Gate G2 concluído).\
> **Gate:** Este documento deve passar no Gate G3 (Tasks → Implement)
> antes do início da implementação.

## Metadados

  -----------------------------------------------------------------------
  Campo                               Valor
  ----------------------------------- -----------------------------------
  ID da Feature                       \[Identificador único\]

  Título                              \[Nome da feature\]

  Specification de origem             \[Caminho ou referência e versão\]

  Plan de origem                      \[Caminho ou referência e versão\]

  Versão das Tasks                    \[Versão\]

  Criado em                           \[Data e hora, com fuso ou UTC\]

  Status geral                        \[DRAFT / PENDING_APPROVAL /
                                      APPROVED / IN_PROGRESS / COMPLETED
                                      / BLOCKED\]

  Responsável pela aprovação          \[Pessoa ou papel, se aplicável\]
  -----------------------------------------------------------------------

### Convenção de arquivos e controle de mudanças

\[Descreva como o projeto mantém a versão aprovada e o acompanhamento da
execução. Se o processo utilizar dois arquivos, mantenha uma cópia
aprovada e imutável e outra operacional com status, evidências e
progresso. Use os caminhos definidos pelo projeto; não presuma
diretórios.\]

-   **Versão aprovada:** \[Caminho / referência\]
-   **Versão de execução:** \[Caminho / referência, se aplicável\]

Alterações no escopo, nos critérios de conclusão ou nas dependências
após a aprovação devem ser registradas e submetidas ao fluxo de revisão
definido pelo projeto. Atualizações rotineiras de status e evidências
podem ocorrer na versão operacional.

------------------------------------------------------------------------

## 1. Estratégia de decomposição

### 1.1 Organização das tarefas

\[Explique como o trabalho será dividido em grupos lógicos. Os grupos
podem representar componentes, módulos, camadas, fluxos, capacidades,
integrações, entregáveis ou fatias verticais, conforme a arquitetura
real.\]

**Critérios de decomposição:** - Cada tarefa deve produzir um resultado
identificável e verificável. - Agrupe tarefas por afinidade técnica ou
por entregável, sem impor uma arquitetura específica. - Respeite
dependências técnicas e a ordem necessária de execução. - Prefira fatias
que possam ser implementadas e validadas de forma independente quando
isso for viável. - Evite tarefas excessivamente amplas, vagas ou que
misturem entregáveis sem relação. - Evite fragmentação artificial em
tarefas muito pequenas que não agreguem controle. - Inclua atividades de
documentação, configuração, migração, observabilidade, segurança e
validação quando forem necessárias ao Plan.

### 1.2 Grupos de trabalho

  ------------------------------------------------------------------------
  Grupo             Escopo /          Componentes       Dependências
                    Entregável        envolvidos        externas ou de
                                                        outros grupos
  ----------------- ----------------- ----------------- ------------------
  \[Grupo 1\]       \[Resultado       \[Componentes\]   \[Dependências\]
                    esperado\]                          

  \[Grupo 2\]       \[Resultado       \[Componentes\]   \[Dependências\]
                    esperado\]                          
  ------------------------------------------------------------------------

### 1.3 Ordem e dependências

\[Explique a ordem de execução e os motivos das dependências. A ordem
deve ser topológica: uma tarefa só pode depender de tarefas que a
precedem. Identifique tarefas paralelizáveis.\]

``` mermaid
flowchart TD
    T01["[T-001: Entregável inicial]"] --> T02["[T-002: Entregável dependente]"]
    T01 --> T03["[T-003: Entregável paralelo]"]
    T02 --> T04["[T-004: Integração / validação]"]
    T03 --> T04
```

O diagrama acima é ilustrativo. Substitua-o pelas dependências reais ou
remova-o se uma lista ordenada for suficiente.

------------------------------------------------------------------------

## 2. Lista de tarefas

Crie uma subseção para cada grupo de trabalho. Ordene as tarefas
respeitando suas dependências. Use identificadores únicos e estáveis
dentro da feature.

### Grupo: \[Nome do grupo\]

#### \[T-001\] --- \[Verbo no infinitivo + entregável específico\]

-   **ID:** `T-[ID]-[NÚMERO]`
-   **Grupo / Componente:** \[Grupo ou componente\]
-   **Objetivo:** \[Resultado concreto que esta tarefa deve produzir.\]
-   **Descrição / Escopo:** \[O que deve ser feito. Delimite o que está
    incluído e, quando necessário, o que não está.\]
-   **Rastreabilidade:**
    -   **User Stories:** \[US-XX, se aplicável\]
    -   **Requisitos:** \[RF-XX\]
    -   **Critérios de aceite:** \[CA-XX\]
    -   **Decisões do Plan:** \[DEC-XX, se aplicável\]
-   **Dependências:** \[IDs de tarefas predecessoras ou "Nenhuma"\]
-   **Artefatos / Áreas afetadas:** \[Arquivos, módulos, serviços,
    configurações, documentos, interfaces ou recursos esperados. Use
    caminhos concretos apenas se confirmados no repositório ou definidos
    no Plan.\]
-   **Abordagem / Orientações técnicas:** \[Restrições, padrões
    existentes, contratos, comportamentos ou decisões que devem orientar
    a execução. Não replique detalhes desnecessários do Plan.\]
-   **Critérios de conclusão (Definition of Done):**
    -   [ ] \[Resultado verificável 1.\]
    -   [ ] \[Resultado verificável 2.\]
    -   [ ] \[Testes ou validações pertinentes executados.\]
    -   [ ] \[Documentação ou evidências atualizadas, se aplicável.\]
-   **Restrições:** \[Limitações, regras de compatibilidade, segurança,
    desempenho ou dependências. Se não houver, indicar "Nenhuma
    identificada".\]
-   **Evidências:** \[Referências a testes, logs, revisões, artefatos ou
    links que comprovem a conclusão; preencher durante a execução.\]
-   **Status:** \[PENDING / READY / IN_PROGRESS / BLOCKED / DONE\]

Repita o modelo para cada tarefa. Não mantenha tarefas de exemplo no
documento final.

### Regras para escrever tarefas

1.  **Objetivo claro:** comece com um verbo de ação e indique o
    entregável.
2.  **Escopo delimitado:** uma tarefa deve ter tamanho suficiente para
    ser executável e revisável, sem esconder múltiplas entregas
    independentes.
3.  **Conclusão verificável:** critérios de conclusão devem permitir
    determinar objetivamente se a tarefa foi concluída.
4.  **Rastreabilidade:** associe tarefas aos requisitos e critérios de
    aceite que elas ajudam a satisfazer. Uma tarefa pode atender vários
    itens e um item pode exigir várias tarefas.
5.  **Dependências explícitas:** não use expressões vagas como "depende
    das anteriores"; liste os IDs.
6.  **Arquivos e caminhos:** não invente nomes, diretórios, classes,
    funções ou arquivos. Se ainda não forem conhecidos, descreva o
    artefato lógico e registre a necessidade de inspeção.
7.  **Tecnologia:** não introduza linguagens, frameworks, bibliotecas,
    serviços ou comandos sem respaldo no Plan ou no contexto verificado
    do projeto.
8.  **Testabilidade:** inclua testes no escopo da tarefa responsável
    pela funcionalidade ou crie tarefas específicas de validação quando
    isso fizer mais sentido.
9.  **Sem duplicidade:** evite que duas tarefas sejam responsáveis pelo
    mesmo entregável sem explicitar a divisão.
10. **Sem implementação antecipada:** este documento define o trabalho e
    seus resultados; o código será produzido na etapa IMPLEMENT.

------------------------------------------------------------------------

## 3. Matriz de rastreabilidade

Demonstre como os requisitos e critérios de aceite serão cobertos pelo
conjunto de tarefas.

  -----------------------------------------------------------------------
  Item da           Tarefas           Cobertura /       Observações
  Specification     relacionadas      Entregável        
  ----------------- ----------------- ----------------- -----------------
  \[RF-XX\]         \[T-XXX, T-YYY\]  \[Como será       \[Observações\]
                                      atendido\]        

  \[CA-XX\]         \[T-XXX\]         \[Como será       \[Observações\]
                                      validado\]        

  \[US-XX\]         \[T-XXX, T-YYY\]  \[Como a          \[Observações\]
                                      necessidade será  
                                      entregue\]        
  -----------------------------------------------------------------------

**Verificações de rastreabilidade:** - Todos os requisitos funcionais
incluídos no escopo possuem uma ou mais tarefas associadas. - Todos os
critérios de aceite possuem tarefas responsáveis por implementação e
validação, conforme aplicável. - Requisitos ou critérios sem tarefa
associada estão explicitamente justificados. - Nenhuma tarefa introduz
escopo novo sem referência à Specification ou a uma decisão aprovada no
Plan.

------------------------------------------------------------------------

## 4. Plano de validação das entregas

### 4.1 Validação por tarefa ou grupo

\[Descreva como os entregáveis serão verificados durante a execução.
Reutilize a estratégia de testes do Plan e detalhe o necessário para
tornar as tarefas executáveis.\]

  -----------------------------------------------------------------------
  Tarefa / Grupo    Verificação       Tipo de validação Evidência
                                                        esperada
  ----------------- ----------------- ----------------- -----------------
  \[T-XXX\]         \[O que           \[Teste / revisão \[Resultado ou
                    verificar\]       / análise /       artefato\]
                                      inspeção\]        

  -----------------------------------------------------------------------

### 4.2 Validação integrada

\[Identifique verificações que dependem da integração de mais de uma
tarefa ou componente, como fluxos completos, contratos, compatibilidade,
migrações ou testes de regressão.\]

  ID           Cenário integrado   Tarefas necessárias   Resultado esperado
  ------------ ------------------- --------------------- --------------------
  INT-VAL-01   \[Cenário\]         \[T-XXX, T-YYY\]      \[Resultado\]

### 4.3 Critérios para conclusão da feature

A feature poderá ser considerada concluída quando: - \[ \] Todas as
tarefas obrigatórias estiverem em estado `DONE`. - \[ \] Todos os
critérios de aceite aplicáveis tiverem sido validados. - \[ \] As
verificações integradas e de regressão necessárias tiverem sido
executadas. - \[ \] Não existirem bloqueios ou defeitos impeditivos
conhecidos. - \[ \] Documentação, evidências e artefatos necessários
estiverem atualizados. - \[ \] Aprovações exigidas pelo processo tiverem
sido obtidas.

Adapte os critérios ao projeto e registre exceções aprovadas.

------------------------------------------------------------------------

## 5. Dependências, bloqueios e gestão da execução

### 5.1 Dependências externas

  ---------------------------------------------------------------------------------
  ID          Dependência     Tipo         Tarefas     Responsável / Condição para
                                           afetadas    Origem        liberação
  ----------- --------------- ------------ ----------- ------------- --------------
  DEP-01      \[Descrição\]   \[Técnica /  \[T-XXX\]   \[Origem\]    \[Condição\]
                              negócio /                              
                              ambiente /                             
                              terceiro\]                             

  ---------------------------------------------------------------------------------

### 5.2 Bloqueios e impedimentos

  -------------------------------------------------------------------------------
  ID          Bloqueio        Tarefas     Impacto       Ação         Status
                              afetadas                  necessária   
  ----------- --------------- ----------- ------------- ------------ ------------
  BLK-01      \[Descrição\]   \[T-XXX\]   \[Impacto\]   \[Ação\]     \[OPEN /
                                                                     RESOLVED\]

  -------------------------------------------------------------------------------

### 5.3 Regras de atualização de status

Utilize os estados definidos pelo projeto. Se não houver convenção
existente, uma sugestão é:

  -----------------------------------------------------------------------
  Status                              Significado
  ----------------------------------- -----------------------------------
  `PENDING`                           A tarefa ainda não está liberada
                                      para execução ou aguarda uma
                                      predecessora.

  `READY`                             Dependências atendidas; tarefa
                                      disponível para execução.

  `IN_PROGRESS`                       Execução iniciada.

  `BLOCKED`                           Execução impedida por dependência,
                                      decisão ou problema identificado.

  `DONE`                              Critérios de conclusão atendidos e
                                      evidências registradas.
  -----------------------------------------------------------------------

Atualize o status somente com base no progresso observado. Não marque
uma tarefa como concluída apenas porque o código foi gerado; verifique
seus critérios de conclusão.

------------------------------------------------------------------------

## 6. Gates e aprovações

Os gates devem seguir o processo SDD definido pelo projeto. Não presuma
papéis, quantidade de revisões ou gates adicionais que não façam parte
do fluxo adotado.

### 6.1 Gates do ciclo SDD

  -----------------------------------------------------------------------
  Gate              Transição         Condição de       Aprovador / Papel
                                      aprovação         
  ----------------- ----------------- ----------------- -----------------
  G1                Specification →   Specification     \[Papel definido
                    Plan              aprovada e        pelo projeto\]
                                      suficientemente   
                                      definida          

  G2                Plan → Tasks      Plan aprovado e   \[Papel definido
                                      apto à            pelo projeto\]
                                      decomposição      

  G3                Tasks → Implement Tarefas           \[Papel definido
                                      completas,        pelo projeto\]
                                      rastreáveis,      
                                      ordenadas e       
                                      verificáveis      
  -----------------------------------------------------------------------

### 6.2 Revisões intermediárias e entrega

\[Inclua revisões por grupo, componente, incremento ou fatia somente
quando o processo do projeto exigir ou quando forem justificadas pela
complexidade e pelo risco.\]

  --------------------------------------------------------------------------------
  Revisão / Gate      Escopo         Condições de    Aprovador /    Status
                                     aprovação       Papel          
  ------------------- -------------- --------------- -------------- --------------
  \[Identificador\]   \[Grupo /      \[Condições\]   \[Papel\]      \[PENDING /
                      entregável\]                                  APPROVED /
                                                                    REJECTED\]

  --------------------------------------------------------------------------------

### 6.3 Resultado do Gate G3

-   **Resultado:** \[APPROVED / REJECTED / APPROVED WITH CONDITIONS\]
-   **Pendências:** \[Lista ou "Nenhuma"\]
-   **Condições para avanço:** \[Condições ou "Nenhuma"\]
-   **Aprovador / Papel:** \[Identificação\]
-   **Data:** \[YYYY-MM-DD\]

------------------------------------------------------------------------

## 7. Checklist de validação das Tasks (Gate G3 --- Tasks → Implement)

### Aderência às entradas

-   [ ] Specification e Plan de origem estão identificados e aprovados.
-   [ ] O escopo das tarefas está alinhado ao escopo aprovado.
-   [ ] Requisitos, critérios de aceite e decisões relevantes estão
    rastreados.
-   [ ] Itens fora de escopo não foram incluídos indevidamente.

### Qualidade da decomposição

-   [ ] As tarefas possuem objetivos e entregáveis claros.
-   [ ] O escopo de cada tarefa é delimitado e executável.
-   [ ] Os critérios de conclusão são objetivos e verificáveis.
-   [ ] As tarefas estão agrupadas de forma coerente com a solução.
-   [ ] A ordem de execução respeita todas as dependências.
-   [ ] Oportunidades de paralelismo estão identificadas sem violar
    dependências.
-   [ ] Não há tarefas duplicadas, órfãs ou excessivamente abrangentes.

### Preparação técnica

-   [ ] Artefatos e áreas afetadas estão identificados sem caminhos
    inventados.
-   [ ] Restrições, padrões e decisões do Plan foram refletidos nas
    tarefas.
-   [ ] Testes e validações necessários estão planejados.
-   [ ] Dependências externas e condições de liberação estão explícitas.
-   [ ] Riscos e pontos que exigem decisão humana foram considerados.

### Rastreabilidade e execução

-   [ ] Todos os RFs e CAs aplicáveis estão cobertos ou possuem
    justificativa.
-   [ ] Cada tarefa possui identificador único e dependências
    explícitas.
-   [ ] A estratégia de evidências permite verificar a conclusão.
-   [ ] Estados e regras de atualização estão definidos.
-   [ ] O conjunto de tarefas permite implementar a feature sem decisões
    essenciais em aberto.

**Resultado do Gate G3:** \[APPROVED / REJECTED / APPROVED WITH
CONDITIONS\]

**Pendências para aprovação:** \[Lista ou "Nenhuma"\]

**Aprovador / Papel:** \[Identificação\]

**Data:** \[YYYY-MM-DD\]

------------------------------------------------------------------------

## Instruções finais para a LLM

1.  Use a Specification e o Plan aprovados como fontes de verdade para
    escopo, comportamento e desenho da solução.
2.  Inspecione o repositório e os artefatos disponíveis antes de definir
    arquivos, caminhos, módulos, comandos ou convenções específicas.
3.  Reutilize a estrutura, os padrões, as ferramentas e os mecanismos
    existentes no projeto.
4.  Não assuma linguagens, frameworks, bibliotecas, arquitetura,
    infraestrutura ou ferramentas de teste sem evidência no contexto ou
    justificativa aprovada no Plan.
5.  Não invente tarefas para componentes, integrações ou entregáveis que
    não sejam necessários à solução.
6.  Não altere silenciosamente requisitos, critérios de aceite, decisões
    ou limites de escopo. Se identificar inconsistências, registre-as
    como pendências para resolução.
7.  Gere tarefas com granularidade adequada à execução e à revisão por
    uma LLM ou por uma pessoa.
8.  Garanta que as dependências formem um grafo acíclico e que a ordem
    apresentada respeite a precedência.
9.  Garanta rastreabilidade bidirecional: cada requisito e critério
    aplicável deve apontar para tarefas, e cada tarefa deve ter uma
    razão rastreável para existir.
10. Inclua critérios de conclusão verificáveis e evidências esperadas;
    não use apenas expressões subjetivas como "funciona corretamente".
11. Separe tarefas de implementação, testes, integração, documentação e
    configuração conforme a necessidade real, evitando duplicação.
12. Registre premissas, dependências externas, bloqueios e decisões
    pendentes. Não resolva lacunas por suposição.
13. Não gere código de produção nesta etapa. O resultado é um plano de
    trabalho executável para orientar a etapa IMPLEMENT.
14. Antes de declarar o documento pronto, execute as verificações do
    Gate G3 e reporte itens não atendidos.
