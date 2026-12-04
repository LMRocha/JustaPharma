# Constitution
**Versão:** 1.0\
**Status:** Documento normativo do projeto\
**Idioma:** PT-br\
**Plataformas-alvo:** Android inicialmente; iOS em evolução\
**Framework:** Flutter / Dart

------------------------------------------------------------------------

## 1. Propósito

Esta Constituição define os princípios técnicos, arquiteturais e de
qualidade, **inegociáveis**, que devem orientar todas as etapas de desenvolvimento do
aplicativo, utilizando a metodologia **Spec-Driven Development (SDD)**:

1.  **Specify** --- definir o comportamento e os critérios de aceitação.
2.  **Plan** --- decidir a abordagem técnica e os componentes
    envolvidos.
3.  **Tasks** --- decompor o plano em tarefas pequenas, ordenadas e
    verificáveis.
4.  **Implement** --- implementar somente o escopo aprovado e validar o
    resultado.

Este documento é a referência normativa para agentes LLM,
desenvolvedores e revisores. As especificações de funcionalidades podem
detalhar o comportamento, mas não devem contrariar os princípios desta
Constituição. Qualquer exceção deve ser justificada e registrada antes
da implementação.

## 2. Princípios fundamentais

### 2.1. Simplicidade proporcional

-   Adotar a solução mais simples que atenda aos requisitos funcionais,
    de qualidade e de manutenção.
-   Não introduzir abstrações, camadas, bibliotecas ou serviços sem uma
    necessidade concreta.
-   Preferir código explícito e legível a mecanismos genéricos ou
    excessivamente configuráveis.
-   Não antecipar requisitos hipotéticos. Preparar pontos de extensão
    apenas quando houver benefício claro e baixo custo.

### 2.2. Separação de responsabilidades

-   A interface não deve conter regras de negócio, parsing de arquivos
    regulatórios ou lógica de comunicação HTTP.
-   O gerenciamento de estado não deve substituir os repositórios nem
    concentrar responsabilidades de infraestrutura.
-   Repositórios coordenam o acesso e a preparação dos dados.
-   Serviços encapsulam integrações externas ou recursos de plataforma.
-   Regras de negócio relevantes devem ser isoladas e testáveis sem
    Flutter UI, câmera ou rede.

### 2.3. Desenvolvimento orientado a especificações

-   Toda funcionalidade deve possuir uma especificação antes da
    implementação.
-   A especificação deve descrever comportamento observável, regras,
    cenários de erro e critérios de aceitação.
-   O plano deve respeitar esta Constituição e a arquitetura existente.
-   As tarefas devem ser pequenas, rastreáveis e verificáveis.
-   A implementação não deve ampliar silenciosamente o escopo aprovado.
-   Dúvidas que afetem regras de negócio, segurança, arquitetura ou
    critérios de aceitação devem ser explicitadas; o agente não deve
    inventar decisões.

### 2.4. Compatibilidade multiplataforma

-   O desenvolvimento inicial será validado em Android.
-   Novas funcionalidades devem evitar dependências desnecessárias de
    APIs exclusivas do Android.
-   Recursos de câmera, permissões e plugins devem ser avaliados quanto
    à compatibilidade com Android e iOS.
-   Diferenças inevitáveis entre plataformas devem ficar encapsuladas
    nos serviços ou adaptadores correspondentes.

## 4. Stack tecnológica padrão

As tecnologias abaixo são o padrão do projeto. Uma mudança exige
justificativa técnica no plano e aprovação antes da implementação.

  -----------------------------------------------------------------------
  Responsabilidade                    Tecnologia padrão
  ----------------------------------- -----------------------------------
  Linguagem                           Dart

  Framework mobile                    Flutter

  Componentes visuais                 Material 3

  Gerenciamento de estado e           Riverpod (`flutter_riverpod`)
  dependências                        

  Navegação                           GoRouter (`go_router`)

  Cliente HTTP                        Dio (`dio`)

  Leitura de código de barras         Mobile Scanner (`mobile_scanner`)

  Serialização JSON                   `json_serializable` quando houver
                                      benefício

  Preferências locais simples         `shared_preferences`, somente para
                                      dados não sensíveis

  Testes                              `flutter_test` e Mocktail

  Análise estática                    `flutter_lints`

  Automação E2E                       Appium, quando aplicável ao
                                      ambiente de testes
  -----------------------------------------------------------------------

### 4.1. Regras para dependências

-   Preferir pacotes mantidos, documentados e compatíveis com a versão
    Flutter/Dart adotada.
-   Usar versões estáveis e mais atualizadas, porém **devem ser compativeis** compatíveis entre si; não adotar versões  pré-release em produção sem justificativa.
-   Registrar dependências no `pubspec.yaml` e manter o `pubspec.lock`
    versionado para a aplicação.
-   Não adicionar uma dependência para resolver algo trivial que possa
    ser implementado com segurança usando recursos nativos do
    Dart/Flutter.
-   Antes de introduzir um pacote, avaliar manutenção, compatibilidade
    Android/iOS, permissões, licenças e impacto no tamanho do
    aplicativo.
-   Não substituir uma tecnologia definida nesta Constituição sem
    registrar motivação, impacto e estratégia de migração.

## 5. Arquitetura obrigatória

### 5.1. Estilo arquitetural

Adotar **Feature-First com MVVM simplificado, Riverpod e Repository
Pattern**, inspirado nas recomendações de arquitetura do Flutter.

A arquitetura deve conter apenas as separações necessárias:

-   **Presentation:** telas, componentes de interface e
    providers/ViewModels.
-   **Data:** repositórios, serviços, modelos de transporte e integração
    com fontes externas.
-   **Domain:** regras de negócio que precisem ser independentes da
    interface e da infraestrutura.
-   **Core:** infraestrutura e recursos realmente compartilhados.

Não é obrigatório criar uma camada Domain completa. Não criar Use Cases,
Interactors, Entities, DataSources, interfaces ou implementações
alternativas para todas as classes por padrão.

### 5.2. Estrutura de diretórios de referência

``` text
lib/
├── main.dart
├── app/
│   ├── app.dart
│   ├── router.dart
│   └── providers.dart
├── core/
│   ├── network/
│   │   └── dio_client.dart
│   ├── errors/
│   │   └── app_exception.dart
│   ├── theme/
│   │   └── app_theme.dart
│   └── utils/
├── features/
│   ├── auth/
│   │   ├── data/
│   │   │   ├── auth_repository.dart
│   │   │   └── auth_service.dart
│   │   └── presentation/
│   │       ├── login_screen.dart
│   │       └── auth_provider.dart
│   ├── home/
│   │   └── presentation/
│   │       └── home_screen.dart
│   └── medicine/
│       ├── data/
│       │   ├── medicine_repository.dart
│       │   ├── barcode_service.dart
│       │   └── anvisa_service.dart
│       ├── models/
│       │   ├── medicine_model.dart
│       │   └── medicine_price_model.dart
│       ├── domain/
│       │   └── price_validator.dart
│       └── presentation/
│           ├── scanner_screen.dart
│           ├── result_screen.dart
│           └── medicine_provider.dart
└── shared/
    └── widgets/
```

A estrutura é uma referência inicial, não uma exigência de criar todos
os arquivos antecipadamente. Criar diretórios e arquivos somente quando
uma funcionalidade realmente precisar deles.

### 5.3. Responsabilidades por componente

  -----------------------------------------------------------------------
  Componente                          Responsabilidade permitida
  ----------------------------------- -----------------------------------
  Screen / Widget                     Renderizar interface, receber
                                      interação e encaminhar eventos

  Provider / ViewModel                Orquestrar operações da tela e
                                      expor estados para a interface

  Repository                          Coordenar obtenção, combinação e
                                      preparação de dados

  Service                             Executar chamadas HTTP, leitura do
                                      scanner ou integração específica

  Model                               Representar dados de domínio ou
                                      transporte, conforme seu uso

  Validator                           Aplicar regras de negócio puras e
                                      determinísticas

  Router                              Declarar rotas e regras de
                                      redirecionamento
  -----------------------------------------------------------------------

### 5.4. Regras de dependência

-   A Presentation pode depender de providers e modelos necessários à
    exibição.
-   Providers/ViewModels podem depender de repositórios e serviços por
    meio de providers do Riverpod.
-   Repositórios podem depender de serviços e modelos.
-   Serviços não podem depender de telas ou widgets.
-   Validadores de domínio não podem depender de Flutter, Riverpod, Dio,
    câmera ou componentes de interface.
-   Evitar dependências circulares.
-   Não acessar diretamente Dio, câmera ou fontes externas a partir de
    uma Screen.
-   Não colocar regras de negócio dentro de widgets, callbacks de
    interface ou interceptors HTTP.

## 6. Estado, navegação e experiência de uso

### 6.1. Estados de interface

Toda operação assíncrona relevante deve representar explicitamente:

-   Estado inicial ou ocioso.
-   Carregamento.
-   Sucesso.
-   Erro.
-   Ausência de resultado ou resultado inconclusivo, quando aplicável.

Evitar telas sem feedback durante chamadas de rede ou processamento.

### 6.2. Navegação

-   Utilizar GoRouter para declarar as rotas.
-   Manter a autenticação e os redirecionamentos centralizados na
    configuração de navegação.
-   Não espalhar verificações de autenticação em múltiplos widgets.
-   Definir nomes e caminhos de rotas de forma consistente.
-   Não passar objetos grandes ou dados regulatórios completos por
    parâmetros de URL; preferir identificadores ou estado apropriado.

### 6.3. Scanner e permissões

-   Solicitar permissão de câmera no contexto em que ela for necessária.
-   Tratar permissão negada, permanentemente negada e câmera
    indisponível.
-   Evitar iniciar múltiplas leituras simultâneas do mesmo código.
-   Permitir que o usuário retome ou tente novamente a leitura após
    erro.
-   Encerrar ou pausar o scanner ao sair da tela, conforme o ciclo de
    vida do widget e as orientações do pacote.
-   Fornecer alternativa manual para informar o código quando isso
    estiver previsto na especificação.

## 7. Segurança e privacidade

-   Não armazenar senhas em texto puro.
-   Não incluir tokens, chaves privadas, credenciais ou segredos no
    código-fonte ou no aplicativo distribuído.
-   Não considerar variáveis de ambiente de build como mecanismo para
    proteger segredos embarcados no app.
-   Usar HTTPS nas comunicações externas.
-   Não registrar dados pessoais, credenciais, tokens ou informações
    sensíveis em logs.
-   Solicitar somente as permissões necessárias.
-   Persistir localmente apenas os dados necessários à funcionalidade.
-   `shared_preferences` não deve ser usado para armazenar credenciais
    ou segredos.
-   Se autenticação real for adicionada, definir armazenamento seguro de
    tokens e ciclo de sessão em uma especificação própria.
-   Dados simulados devem ser claramente separados de dados reais.

## 8. Padrões de código

-   Seguir as convenções oficiais de Dart e Flutter.
-   Usar `flutter_lints` e manter o projeto sem erros de análise
    estática.
-   Preferir nomes descritivos e consistentes em inglês para classes,
    métodos, variáveis e arquivos, salvo convenção já estabelecida no
    repositório.
-   Manter widgets pequenos quando isso melhorar legibilidade ou
    reutilização; não fragmentar artificialmente cada elemento visual.
-   Preferir imutabilidade para modelos e estados quando viável.
-   Tratar erros de forma explícita; evitar `catch` vazio, `dynamic`
    desnecessário e supressão indiscriminada de warnings.
-   Não usar `print` para logging de produção.
-   Evitar comentários que apenas repetem o código. Documentar decisões,
    regras não óbvias e limitações.
-   Não criar classes genéricas ou utilitários globais sem necessidade
    demonstrável.
-   Não alterar arquivos ou configurações fora do escopo sem explicar a
    necessidade.

## 9. Testes e critérios de qualidade

### 9.1. Estratégia mínima de testes

  -----------------------------------------------------------------------
  Tipo                    Escopo                  Ferramentas
  ----------------------- ----------------------- -----------------------
  Unitário                Validadores, regras e   `flutter_test`
                          transformações          

  Unitário                Repositórios e          `flutter_test` +
                          providers com           Mocktail
                          dependências simuladas  

  Widget                  Login, Home, Scanner e  `flutter_test`
                          Resultado               

  Integração              Câmera e fluxos que     `integration_test`,
                          dependem de plataforma  quando necessário

  E2E                     Fluxo completo do       Appium, quando
                          usuário                 configurado
  -----------------------------------------------------------------------

### 9.2. Cenários mínimos do produto

-   Autenticação válida e inválida.
-   Navegação após autenticação.
-   Permissão de câmera concedida ou negada.
-   Leitura de código válido e inválido.
-   Medicamento encontrado e não encontrado.
-   Falha ou indisponibilidade da fonte regulatória.
-   Dados regulatórios ausentes, inválidos ou desatualizados.
-   Preço abaixo do limite.
-   Preço exatamente igual ao limite.
-   Preço acima do limite.
-   Diferentes alíquotas e classificações tributárias, quando
    aplicáveis.

### 9.3. Critérios de conclusão

Uma tarefa só pode ser considerada concluída quando:

-   Atende aos critérios de aceitação da especificação.
-   Respeita a arquitetura e esta Constituição.
-   Inclui ou atualiza testes proporcionais à mudança.
-   Não introduz erros de análise estática.
-   Não deixa código temporário, mocks ou dados de demonstração
    confundíveis com comportamento de produção.
-   Apresenta tratamento adequado para estados de erro e carregamento.
-   Registra limitações ou decisões pendentes.

Comandos de validação padrão:

``` bash
flutter pub get
dart format --output=none --set-exit-if-changed .
flutter analyze
flutter test
```

Executar os testes de integração ou E2E quando a alteração afetar esses
fluxos e o ambiente estiver disponível.

## 10. Diretrizes obrigatórias para o fluxo SDD

### 10.1. Specify

A especificação deve conter, conforme aplicável:

-   Objetivo e contexto da funcionalidade.
-   Escopo incluído e explicitamente excluído.
-   Atores e fluxo principal.
-   Regras de negócio.
-   Estados de sucesso, erro, carregamento e ausência de dados.
-   Requisitos de plataforma e permissões.
-   Critérios de aceitação verificáveis.
-   Requisitos de teste.
-   Dúvidas e premissas ainda não confirmadas.

Não iniciar o planejamento de uma funcionalidade com regras de negócio
críticas ambíguas.

### 10.2. Plan

O plano deve:

-   Identificar as features e arquivos afetados.
-   Explicar como a solução se encaixa na arquitetura atual.
-   Reutilizar componentes existentes quando apropriado.
-   Identificar dependências novas e justificar cada uma.
-   Descrever alterações de dados, navegação, estado e integrações.
-   Considerar Android e a compatibilidade futura com iOS.
-   Identificar riscos, limitações e decisões pendentes.
-   Evitar refatorações não relacionadas ao requisito.

O plano não deve propor uma arquitetura mais complexa do que a
necessária.

### 10.3. Tasks

As tarefas devem:

-   Ser pequenas, ordenadas e executáveis.
-   Ter resultado verificável.
-   Indicar arquivos ou componentes envolvidos quando possível.
-   Separar implementação, testes e configuração quando isso facilitar a
    validação.
-   Identificar dependências entre tarefas.
-   Incluir critérios de conclusão.
-   Evitar tarefas vagas como "implementar toda a arquitetura" ou
    "ajustar o projeto".

### 10.4. Implement

Durante a implementação, o agente deve:

1.  Ler esta Constituição e os artefatos SDD relevantes.
2.  Inspecionar o código existente antes de alterá-lo.
3.  Implementar somente as tarefas aprovadas.
4.  Seguir os padrões e responsabilidades definidos.
5.  Não inventar contratos de API, campos, endpoints, regras tributárias
    ou dados regulatórios.
6.  Criar ou atualizar testes.
7.  Executar os comandos de validação disponíveis.
8.  Relatar arquivos alterados, decisões tomadas, testes executados e
    limitações.

Se surgir uma decisão que altere o escopo, a arquitetura ou uma regra de
negócio, interromper a implementação dessa parte e solicitar
esclarecimento ou atualizar os artefatos SDD antes de prosseguir.

## 11. Restrições explícitas --- evitar overengineering

Não introduzir sem justificativa aprovada:

-   Clean Architecture completa com todas as camadas e abstrações.
-   Bloc em paralelo ao Riverpod.
-   GetX em paralelo ao Riverpod/GoRouter.
-   Injectable ou GetIt apenas para registrar dependências que o
    Riverpod já gerencia.
-   Freezed ou geração de código para modelos triviais.
-   Banco de dados local, SQLite ou Drift sem requisito de persistência
    estruturada.
-   Firebase ou outro BaaS sem requisito que o justifique.
-   Microsserviços, filas, mensageria ou arquitetura distribuída.
-   Múltiplos módulos Flutter para uma aplicação inicialmente pequena.
-   Interfaces para toda classe concreta sem necessidade real de
    substituição ou isolamento.
-   Camadas de Use Case que apenas encaminhem uma chamada sem
    acrescentar regra, coordenação ou valor.
-   Cache, sincronização offline ou observabilidade avançada sem
    requisito definido.

A ausência desses componentes não é uma deficiência arquitetural. Eles
podem ser introduzidos futuramente quando requisitos concretos
justificarem o custo.

## 12. Gestão de mudanças na Constituição

Esta Constituição deve permanecer curta o suficiente para ser consultada
em todas as etapas SDD e estável o suficiente para orientar decisões
consistentes.

Uma proposta de alteração deve incluir:

1.  Princípio ou regra que precisa mudar.
2.  Motivação e problema concreto.
3.  Impacto na arquitetura, stack, testes e manutenção.
4.  Compatibilidade com funcionalidades existentes.
5.  Plano de migração, quando aplicável.

Mudanças não devem ser feitas silenciosamente durante a implementação de
uma feature. Atualizar a versão e registrar a alteração no histórico do
projeto.

------------------------------------------------------------------------

## 13. Regra final para agentes LLM

**A solução correta é a menor solução que atende integralmente à
especificação, preserva a separação de responsabilidades, pode ser
testada e respeita esta Constituição.**

Antes de adicionar uma nova camada, biblioteca, abstração ou serviço, o
agente deve responder:

-   Qual requisito concreto exige isso?
-   A arquitetura atual não consegue atender ao requisito de forma
    simples?
-   Qual custo de manutenção essa decisão introduz?
-   Existe uma alternativa menor e compatível com esta Constituição?

Se não houver justificativa objetiva, não adicionar.
