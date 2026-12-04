# Plan \[ID\] --- \[Título da Feature\]

> **Tipo:** Template genérico para a etapa PLAN do SDD\
> **Instrução:** Copie este arquivo para o diretório de planejamento
> definido pelo projeto e substitua todos os campos entre colchetes.
> Remova seções não aplicáveis, justificando quando necessário.\
> **Entrada obrigatória:** Specification aprovada, incluindo contexto,
> User Stories, requisitos funcionais, critérios de aceite, fora de
> escopo e questões resolvidas.\
> **Gate:** Este documento deve ser aprovado no Gate G2 (Plan → Tasks)
> antes da decomposição em tarefas.

## Metadados

  Campo                      Valor
  -------------------------- -----------------------------------
  ID da Feature              \[Identificador único\]
  Título                     \[Nome da feature\]
  Specification de origem    \[Caminho ou referência\]
  Versão do Plan             \[Versão\]
  Status                     \[Draft / In Review / Approved\]
  Responsável pela revisão   \[Pessoa ou papel, se aplicável\]

------------------------------------------------------------------------

## 1. Arquitetura e desenho da solução

### 1.1 Visão geral da solução

\[Explique como a solução proposta atende ao problema e aos requisitos
da Specification. Descreva os principais componentes, suas
responsabilidades, limites e relações.\]

Inclua um diagrama quando ele facilitar a compreensão. Escolha a notação
adequada ao tipo de sistema (por exemplo, diagrama de componentes,
módulos, sequência, fluxo ou implantação). Não force o uso de uma
notação específica.

``` mermaid
flowchart TD
    A["[Origem / Ator]"] --> B["[Componente ou processo]"]
    B --> C["[Componente ou serviço dependente]"]
    C --> D["[Resultado / Destino]"]
```

**Orientações para preenchimento:** - Identifique apenas componentes
relevantes para esta feature. - Mostre dependências, direção do fluxo e
fronteiras relevantes. - Diferencie componentes existentes dos novos ou
modificados. - Indique sistemas externos, integrações e pontos de
persistência, quando aplicável. - Não invente componentes ou tecnologias
que não sejam necessários ou sustentados pelo contexto. - Se a solução
não exigir uma arquitetura distribuída ou modular, represente a
estrutura real sem criar camadas artificiais.

### 1.2 Componentes, módulos e responsabilidades

Descreva os componentes envolvidos, independentemente de linguagem,
framework, plataforma ou estilo arquitetural.

  -----------------------------------------------------------------------------------------
  Componente /   Situação       Responsabilidade       Dependências /     Observações
  Módulo         (existente /                          Interfaces         
                 novo /                                                   
                 alterado)                                                
  -------------- -------------- ---------------------- ------------------ -----------------
  \[Nome\]       \[Situação\]   \[Responsabilidade\]   \[Dependências\]   \[Observações\]

  -----------------------------------------------------------------------------------------

### 1.3 Organização e impacto no projeto

\[Indique onde a solução será incorporada à estrutura existente. Use os
caminhos, pacotes, módulos, serviços, diretórios ou artefatos reais do
projeto somente quando forem conhecidos.\]

  -----------------------------------------------------------------------
  Área /            Ação (criar /     Finalidade        Requisitos
  Localização       alterar /                           relacionados
                    reutilizar)                         
  ----------------- ----------------- ----------------- -----------------
  \[Local ou        \[Ação\]          \[Finalidade\]    \[RFs / CAs\]
  artefato\]                                            

  -----------------------------------------------------------------------

Se a estrutura do repositório ainda não for conhecida, registre isso
como uma premissa ou questão em aberto em vez de inventar caminhos.

### 1.4 Decisões de arquitetura e design

Registre as decisões necessárias para orientar a implementação. Não
escolha linguagens, frameworks, bibliotecas, serviços ou padrões por
preferência: considere as restrições do projeto, os requisitos e as
alternativas viáveis.

  -------------------------------------------------------------------------------------------
  ID          Tema        Decisão       Alternativas       Justificativa       Impactos /
                          proposta      consideradas                           Trade-offs
  ----------- ----------- ------------- ------------------ ------------------- --------------
  DEC-01      \[Tema\]    \[Decisão\]   \[Alternativas\]   \[Justificativa\]   \[Impactos\]

  -------------------------------------------------------------------------------------------

Quando não houver decisão relevante, declare explicitamente que não há
decisões arquiteturais adicionais para esta feature.

------------------------------------------------------------------------

## 2. Modelo de dados e informações

### 2.1 Entidades e estruturas de dados

\[Identifique os conceitos, entidades, objetos, documentos, mensagens ou
estruturas de dados necessários à feature. Descreva atributos
relevantes, tipos conceituais, obrigatoriedade, relacionamentos e origem
dos dados. Não imponha uma tecnologia ou representação específica.\]

  ------------------------------------------------------------------------------
  Entidade /     Campo /        Significado     Obrigatório?    Restrições /
  Estrutura      Atributo                                       Observações
  -------------- -------------- --------------- --------------- ----------------
  \[Nome\]       \[Campo\]      \[Descrição\]   \[Sim / Não /   \[Restrições\]
                                                Condicional\]   

  ------------------------------------------------------------------------------

Inclua um diagrama ou exemplo estrutural apenas quando isso ajudar a
eliminar ambiguidades. Identifique claramente exemplos ilustrativos,
dados persistidos e dados transitórios.

### 2.2 Validação e integridade dos dados

\[Defina as validações necessárias nas fronteiras relevantes do sistema
e as regras de integridade. Considere entradas de usuários, integrações,
persistência, processamento e saída, conforme aplicável.\]

  -----------------------------------------------------------------------
  Dado / Operação   Regra de          Comportamento     Local / Fronteira
                    validação         quando inválido   de validação
  ----------------- ----------------- ----------------- -----------------
  \[Dado ou         \[Regra\]         \[Resposta        \[Fronteira\]
  operação\]                          esperada\]        

  -----------------------------------------------------------------------

Não presuma bibliotecas ou mecanismos de validação. A escolha da
tecnologia de implementação deve respeitar o stack e os padrões
existentes no projeto.

### 2.3 Regras de negócio

Liste as regras necessárias à feature, com identificadores rastreáveis.

-   **RN-01:** \[Regra de negócio objetiva.\]
-   **RN-02:** \[Regra de negócio objetiva.\]
-   **RN-03:** \[Regra de negócio objetiva.\]

Para cada regra, indique os requisitos e critérios de aceite
relacionados quando aplicável. Não introduza regras que não estejam
fundamentadas na Specification ou em decisões explicitamente registradas
neste Plan.

### 2.4 Persistência e ciclo de vida dos dados

\[Quando aplicável, descreva quais dados precisam ser armazenados,
consultados, atualizados, removidos ou mantidos temporariamente.
Identifique requisitos de retenção, consistência, concorrência,
recuperação e migração.\]

Se não houver persistência ou gestão de ciclo de vida de dados,
registre: **Não aplicável**, com justificativa.

------------------------------------------------------------------------

## 3. Contratos e integrações

### 3.1 Interfaces e contratos

\[Identifique os pontos de interação entre componentes internos,
usuários, sistemas externos ou serviços. Use o formato adequado ao tipo
de interface: API, função, evento, mensagem, arquivo, comando, interface
visual, protocolo ou outro.\]

  ----------------------------------------------------------------------------------------
  ID         Interface / Origem       Destino       Entrada       Saída /     Falhas /
             Operação                                             Resultado   Erros
  ---------- ----------- ------------ ------------- ------------- ----------- ------------
  INT-01     \[Nome\]    \[Origem\]   \[Destino\]   \[Entrada\]   \[Saída\]   \[Falhas\]

  ----------------------------------------------------------------------------------------

Documente detalhes adicionais quando necessários: - Formato e estrutura
dos dados. - Regras de autenticação e autorização. - Códigos, estados ou
categorias de resultado. - Timeout, retentativas e idempotência. -
Versionamento e compatibilidade. - Tratamento de indisponibilidade. -
Requisitos de segurança e privacidade.

Não inclua interfaces hipotéticas. Se a feature não possuir integrações
ou contratos relevantes, registre a justificativa.

### 3.2 Integrações externas

\[Descreva serviços, sistemas, dispositivos, provedores ou dependências
externas necessários à solução.\]

  -----------------------------------------------------------------------------------
  Integração     Finalidade       Dados /        Dependências       Alternativa /
                                  Operações                         Contingência
                                  envolvidos                        
  -------------- ---------------- -------------- ------------------ -----------------
  \[Nome\]       \[Finalidade\]   \[Dados /      \[Dependências\]   \[Alternativa\]
                                  operações\]                       

  -----------------------------------------------------------------------------------

### 3.3 Compatibilidade e evolução dos contratos

\[Descreva impactos sobre contratos existentes, consumidores, versões,
formatos de dados ou integrações. Indique estratégias de compatibilidade
e migração quando necessárias.\]

------------------------------------------------------------------------

## 4. Decisões, alternativas e trade-offs

Consolide as decisões relevantes para a implementação. Esta seção pode
referenciar as decisões de arquitetura da seção 1.4, evitando
duplicações.

  ------------------------------------------------------------------------------------------
  ID          Decisão       Benefícios       Custos /           Riscos       Mitigação
                                             Desvantagens                    
  ----------- ------------- ---------------- ------------------ ------------ ---------------
  DEC-01      \[Decisão\]   \[Benefícios\]   \[Desvantagens\]   \[Riscos\]   \[Mitigação\]

  ------------------------------------------------------------------------------------------

**Critérios para decisões:** - Compatibilidade com a arquitetura e os
padrões existentes. - Atendimento aos requisitos e critérios de
aceite. - Complexidade de implementação e manutenção. - Segurança,
privacidade e conformidade. - Desempenho, escalabilidade e
confiabilidade, quando relevantes. - Custo operacional e dependências
externas. - Facilidade de teste, observabilidade e evolução.

Diferencie decisões confirmadas de hipóteses ainda não validadas.

------------------------------------------------------------------------

## 5. Riscos, premissas e pontos de atenção

### 5.1 Riscos

Registre fatores que podem comprometer prazo, qualidade, segurança,
operação ou atendimento aos requisitos.

  --------------------------------------------------------------------------------------
  ID          Risco           Probabilidade   Impacto     Estratégia   Responsável /
                                                          de mitigação Papel
  ----------- --------------- --------------- ----------- ------------ -----------------
  RSK-01      \[Descrição\]   \[Baixa / Média \[Baixo /   \[Ação\]     \[Responsável\]
                              / Alta\]        Médio /                  
                                              Alto\]                   

  --------------------------------------------------------------------------------------

### 5.2 Premissas e dependências

  -----------------------------------------------------------------------------
  ID             Tipo            Descrição       Como validar    Impacto se não
                                                                 confirmada
  -------------- --------------- --------------- --------------- --------------
  PRE-01         \[Premissa /    \[Descrição\]   \[Validação\]   \[Impacto\]
                 Dependência\]                                   

  -----------------------------------------------------------------------------

### 5.3 Pontos que exigem atenção humana

Liste decisões, validações ou atividades que não devem ser assumidas
como resolvidas pela LLM sem confirmação de uma pessoa ou papel
autorizado.

-   [ ] **\[Ponto de atenção\]:** \[O que precisa ser avaliado, por quem
    e qual decisão é necessária.\]
-   [ ] **\[Ponto de atenção\]:** \[O que precisa ser avaliado, por quem
    e qual decisão é necessária.\]

Considere, quando aplicável, segurança, privacidade, permissões, custos,
conformidade, mudanças irreversíveis, credenciais, infraestrutura e
decisões de produto.

------------------------------------------------------------------------

## 6. Estratégia de testes e validação

### 6.1 Abordagem geral

\[Explique como a solução será validada. Selecione os níveis e tipos de
teste adequados à feature e ao sistema existente. Não prescreva
frameworks ou ferramentas sem justificativa.\]

### 6.2 Cobertura por nível de teste

  -----------------------------------------------------------------------
  Nível / Tipo      Escopo            Cenários          Critérios de
                                      principais        aceite
                                                        relacionados
  ----------------- ----------------- ----------------- -----------------
  Unitário /        \[Unidade         \[Cenários\]      \[CAs\]
  componente        isolada\]                           

  Integração        \[Interação entre \[Cenários\]      \[CAs\]
                    componentes\]                       

  Contrato /        \[Interfaces e    \[Cenários\]      \[CAs\]
  compatibilidade   contratos\]                         

  Sistema / ponta a \[Fluxos          \[Cenários\]      \[CAs\]
  ponta             completos\]                         

  Não funcional     \[Desempenho,     \[Cenários\]      \[CAs\]
                    segurança,                          
                    acessibilidade                      
                    etc., se                            
                    aplicável\]                         
  -----------------------------------------------------------------------

Remova os níveis não aplicáveis e acrescente outros quando necessário.

### 6.3 Matriz de rastreabilidade

Todo requisito e critério de aceite da Specification deve possuir uma
estratégia de validação ou uma justificativa explícita para não ser
testado automaticamente.

  -----------------------------------------------------------------------
  Requisito /       Cenário de        Tipo de teste     Resultado
  Critério          validação                           esperado
  ----------------- ----------------- ----------------- -----------------
  \[RF-XX / CA-XX\] \[Cenário\]       \[Tipo\]          \[Resultado\]

  -----------------------------------------------------------------------

### 6.4 Dados e ambiente de teste

\[Descreva os dados, configurações, ambientes, dispositivos, serviços
simulados ou recursos necessários para executar os testes. Não inclua
credenciais ou segredos.\]

### 6.5 Critérios de conclusão dos testes

\[Defina condições objetivas para considerar a validação concluída, como
cobertura dos critérios de aceite, ausência de defeitos impeditivos,
verificações de regressão e aprovação necessária.\]

------------------------------------------------------------------------

## 7. Checklist de validação do Plan (Gate G2 --- Plan → Tasks)

O Plan só deve avançar para Tasks quando os itens aplicáveis estiverem
atendidos.

### Aderência à Specification

-   [ ] A solução proposta responde ao problema e ao objetivo descritos
    na Specification.
-   [ ] User Stories, requisitos funcionais e critérios de aceite foram
    considerados.
-   [ ] Itens fora de escopo foram respeitados.
-   [ ] Questões em aberto que bloqueiam o planejamento foram resolvidas
    ou formalmente aceitas como pendências.

### Arquitetura e desenho

-   [ ] Componentes, responsabilidades e dependências estão descritos.
-   [ ] Fluxos e integrações relevantes estão claros.
-   [ ] Impactos sobre elementos existentes foram identificados.
-   [ ] Decisões relevantes e alternativas foram justificadas.
-   [ ] Nenhuma tecnologia ou arquitetura foi imposta sem fundamento no
    contexto do projeto.

### Dados e contratos

-   [ ] Modelos de dados e regras de negócio necessários estão
    descritos.
-   [ ] Validações e integridade dos dados foram consideradas.
-   [ ] Interfaces, contratos e integrações aplicáveis estão definidos.
-   [ ] Compatibilidade e evolução foram avaliadas quando relevantes.

### Riscos e validação

-   [ ] Riscos, premissas e dependências foram registrados.
-   [ ] Pontos que exigem decisão ou aprovação humana estão explícitos.
-   [ ] A estratégia de testes é adequada à solução.
-   [ ] Todos os critérios de aceite possuem cobertura de validação ou
    justificativa.
-   [ ] Critérios de conclusão estão definidos.

### Preparação para Tasks

-   [ ] O desenho possui detalhamento suficiente para decomposição em
    tarefas.
-   [ ] As tarefas futuras poderão ser relacionadas a componentes,
    requisitos ou entregáveis identificáveis.
-   [ ] Dependências e possíveis bloqueios de execução estão
    identificados.
-   [ ] O documento contém decisões de planejamento, não código ou
    implementação antecipada.

**Resultado do Gate G2:** \[Approved / Rejected / Approved with
conditions\]

**Pendências para aprovação:** \[Lista ou "Nenhuma"\]

**Aprovador / Papel:** \[Identificação\]

**Data:** \[YYYY-MM-DD\]
