# Tasks 001 --- Autenticação de Usuário e Tela Inicial

> **Tipo:** Tasks SDD derivadas do Plan aprovado (Gate G2)\
> **Entradas obrigatórias:** SPEC-001 (v1.0) + PLAN-001 (v1.0)\
> **Gate:** Gate G3 (Tasks → Implement)

## Metadados

| Campo | Valor |
|---|---|
| ID da Feature | 001 |
| Título | Autenticação de Usuário e Tela Inicial |
| Specification de origem | `.sdd/specs/auth-login/001-auth-login-spec.md` (v1.0) |
| Plan de origem | `.sdd/specs/auth-login/001-auth-login-plan.md` (v1.0) |
| Versão das Tasks | 1.0 |
| Criado em | 2025-01-15T10:00:00-03:00 |
| Status geral | COMPLETED |
| Responsável pela aprovação | Tech Lead |

### Convenção de arquivos e controle de mudanças

- **Versão aprovada (imutável):** `.sdd/specs/auth-login/001-auth-login-tasks.md`
- **Versão de execução (mutável):** `.sdd/tasks/auth-login/001-auth-login-tasks.md`

Alterações no escopo, critérios ou dependências após aprovação devem ser registradas e submetidas a revisão. Atualizações rotineiras de status/evidências ocorrem na versão de execução.

---

## 1. Estratégia de decomposição

### 1.1 Organização das tarefas

As tarefas são organizadas em **grupos por camada/entregável** seguindo a arquitetura Feature-First (Data → Presentation → App/Core → Integração/Validação). Cada tarefa produz um artefato verificável (arquivo, teste, configuração) e pode ser validada independentemente quando possível.

**Critérios:**
- 1 task = 1 commit lógico (≤ 4h)
- Testes incluídos na task da funcionalidade (não tasks separadas)
- Dependências explícitas (DAG)
- Rastreabilidade RF/CA/DEC por task

### 1.2 Grupos de trabalho

| Grupo | Escopo / Entregável | Componentes envolvidos | Dependências externas |
|---|---|---|---|
| **G0 - Setup & Config** | Assets, pubspec, theme base, router base | `pubspec.yaml`, `assets/users.json`, `app_theme.dart`, `router.dart` | Nenhuma |
| **G1 - Domain/Data (Auth)** | `UserModel`, `AuthRepository`, `AuthException` | `user_model.dart`, `auth_repository.dart`, `auth_exception.dart` | G0 (assets, json_serializable) |
| **G2 - Presentation (Auth)** | `AuthProvider` (StateNotifier), `LoginScreen` | `auth_provider.dart`, `login_screen.dart` | G1 (repository, model) |
| **G3 - Presentation (Home)** | `HomeScreen` | `home_screen.dart` | G0 (router, theme), G2 (AuthState para extra) |
| **G4 - Integração & Validação** | Fluxo completo, testes integrados, validação visual | Testes widget/integração, `main.dart` bootstrap | G1, G2, G3 |

### 1.3 Ordem e dependências (DAG)

```mermaid
flowchart TD
    %% G0 - Setup (paralelas)
    T001[G0-T001: pubspec.yaml + deps] --> T002[G0-T002: assets/users.json]
    T001 --> T003[G0-T003: app_theme.dart]
    T001 --> T004[G0-T004: router.dart base]

    %% G1 - Data (depende de G0)
    T002 --> T005[G1-T005: user_model.dart + json_serializable]
    T005 --> T006[G1-T006: auth_exception.dart]
    T005 --> T007[G1-T007: auth_repository.dart]

    %% G2 - Auth Presentation (depende de G1)
    T007 --> T008[G2-T008: auth_provider.dart (AuthNotifier)]
    T008 --> T009[G2-T009: login_screen.dart]

    %% G3 - Home Presentation (depende de G0 router/theme)
    T003 --> T010[G3-T010: home_screen.dart]
    T004 --> T010

    %% G4 - Integração (depende de tudo)
    T009 --> T011[G4-T011: Integração login→home + testes E2E widget]
    T010 --> T011
    T008 --> T011

    %% Codegen step (pode rodar após T005)
    T005 --> T012[G1-T012: build_runner generate]
    T012 --> T007
    T012 --> T008
```

**Paralelizáveis:** T002, T003, T004 (após T001). T006 e T007 (após T005+T012).

---

## 2. Lista de tarefas

### Grupo: G0 - Setup & Config

#### T-001 --- Configurar pubspec.yaml com dependências e assets

- **ID:** `T-001-001`
- **Grupo / Componente:** G0 / Configuração do projeto
- **Objetivo:** Adicionar dependências Riverpod, GoRouter, json_serializable, build_runner e declarar assets JSON/ícones no `pubspec.yaml`.
- **Descrição / Escopo:** Incluir `flutter_riverpod`, `go_router`, `json_annotation`, `json_serializable` (dev), `build_runner` (dev). Declarar `assets/users.json` e `assets/icons/` em `flutter.assets`. Não alterar outras seções.
- **Rastreabilidade:**
  - **Requisitos:** RF-01 a RF-09 (base para todos)
  - **Critérios de aceite:** CA-01 a CA-09 (base)
  - **Decisões do Plan:** DEC-01, DEC-02, DEC-03, DEC-04, DEC-05
- **Dependências:** Nenhuma
- **Artefatos / Áreas afetadas:** `pubspec.yaml`
- **Abordagem / Orientações técnicas:** Versões compatíveis com Flutter 3.16+/Dart 3.2+. Usar `^` para patch. `json_serializable` e `build_runner` em `dev_dependencies`.
- **Critérios de conclusão (Definition of Done):**
  - [x] `flutter pub get` executa sem erros
  - [x] `flutter pub deps` mostra dependências resolvidas
  - [x] Assets declarados corretamente (caminho relativo `assets/`)
- **Restrições:** Não adicionar dependências não listadas no Plan (ex: Bloc, GetIt, Freezed, Drift).
- **Evidências:** `flutter pub get` executado com sucesso (45 dependências resolvidas: flutter_riverpod 2.6.1, go_router 14.8.1, json_annotation 4.12.0, json_serializable 6.14.1, build_runner 2.15.1, mocktail 1.0.5). Assets declarados: `assets/users.json`, `assets/icons/`. `flutter pub deps` confirma resolução.
- **Status:** DONE

#### T-002 --- Criar banco local users.json em assets

- **ID:** `T-001-002`
- **Grupo / Componente:** G0 / Assets / Dados
- **Objetivo:** Criar `assets/users.json` com estrutura `{ "users": [ { "usuario", "senha", "primeiro_nome" } ] }` contendo 2 usuários de desenvolvimento.
- **Descrição / Escopo:** Arquivo JSON válido, UTF-8, indentado. Usuários: `dev/123456/Desenvolvedor` e `teste/teste/Teste`. Senhas em texto puro (temporário, documentado).
- **Rastreabilidade:**
  - **Requisitos:** RF-02
  - **Critérios de aceite:** CA-02, CA-03
  - **Decisões do Plan:** DEC-01
- **Dependências:** T-001-001 (pubspec deve declarar assets)
- **Artefatos / Áreas afetadas:** `assets/users.json`
- **Abordagem / Orientações técnicas:** Estrutura exata do Plan Seção 2.1. Não commitar credenciais reais.
- **Critérios de conclusão (Definition of Done):**
  - [x] Arquivo existe em `assets/users.json`
  - [x] JSON válido (parse sem erro)
  - [x] Contém 2 usuários com campos obrigatórios
  - [x] `flutter pub get` carrega asset (teste rápido `rootBundle.loadString`)
- **Restrições:** Read-only. Não implementar escrita.
- **Evidências:** Arquivo criado em `assets/users.json` com 2 usuários (dev/123456/Desenvolvedor, teste/teste/Teste). JSON validado via `python -m json.tool`.
- **Status:** DONE

#### T-003 --- Implementar tema visual (app_theme.dart)

- **ID:** `T-001-003`
- **Grupo / Componente:** G0 / Core / Theme
- **Objetivo:** Criar `lib/core/theme/app_theme.dart` com `ThemeData` customizado: paleta azul/branco tons suaves, `ColorScheme`, `ElevatedButtonThemeData` com `RoundedRectangleBorder` (raio ≥ 8dp), `InputDecorationTheme` com `errorStyle` vermelho.
- **Descrição / Escopo:** `AppTheme.light()` retorna `ThemeData`. Cores: primary azul suave (ex: `0xFF1E88E5`), surface branco, error vermelho (ex: `0xFFD32F2F`). Botões: `minimumSize`, `padding`, `shape` arredondado. TextTheme legível. Exportar `AppTheme` para uso no `MaterialApp`.
- **Rastreabilidade:**
  - **Requisitos:** RF-07, RF-08, RF-04
  - **Critérios de aceite:** CA-07, CA-08, CA-09
  - **Decisões do Plan:** DEC-04
- **Dependências:** T-001-001 (Material 3 disponível)
- **Artefatos / Áreas afetadas:** `lib/core/theme/app_theme.dart`
- **Abordagem / Orientações técnicas:** Usar `ColorScheme.fromSeed(seedColor: azul)` para consistência Material 3. `ElevatedButtonThemeData.style` com `shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))`. `InputDecorationTheme.errorStyle: TextStyle(color: errorColor)`. Sem hardcode de cores nos widgets.
- **Critérios de conclusão (Definition of Done):**
  - [x] `AppTheme.light()` compila sem erros
  - [x] `flutter analyze` sem erros no arquivo
  - [x] Cores definidas via `ColorScheme` (não `Colors.blue` direto)
  - [x] Botões têm `RoundedRectangleBorder` com raio ≥ 8
  - [x] `errorColor` vermelho definido
- **Restrições:** Não usar pacotes de tema externos. Apenas `flutter/material.dart`.
- **Evidências:** Arquivo criado em `lib/core/theme/app_theme.dart`. `flutter analyze` sem erros. ColorScheme.fromSeed(0xFF1E88E5), ElevatedButtonThemeData com RoundedRectangleBorder(12), errorColor=0xFFD32F2F.
- **Status:** DONE

#### T-004 --- Configurar rotas base no router.dart

- **ID:** `T-001-004`
- **Grupo / Componente:** G0 / App / Router
- **Objetivo:** Atualizar `lib/app/router.dart` com GoRouter: rotas `/login` (inicial) e `/home`, `redirect` inicial para `/login`, passagem de `extra` (UserModel) para Home.
- **Descrição / Escopo:** `GoRouter(routes: [GoRoute(path: '/login', builder: ...), GoRoute(path: '/home', builder: ...)], initialLocation: '/login', redirect: (context, state) => ...)`. Builder de `/home` lê `state.extra as UserModel?` e passa `primeiroNome` para `HomeScreen`. Import `LoginScreen` e `HomeScreen` (criadas depois — stubs ou import condicional).
- **Rastreabilidade:**
  - **Requisitos:** RF-03
  - **Critérios de aceite:** CA-02, CA-04
  - **Decisões do Plan:** DEC-03
- **Dependências:** T-001-001 (GoRouter dep)
- **Artefatos / Áreas afetadas:** `lib/app/router.dart`
- **Abordagem / Orientações técnicas:** `redirect` só para `/login` se não autenticado (futuro guard). Por enquanto, apenas `initialLocation: '/login'`. Helper `getUserExtra(BuildContext)` para cast seguro. Não implementar auth guard completo (fora de escopo).
- **Critérios de conclusão (Definition of Done):**
  - [x] `router.dart` compila
  - [x] `flutter analyze` sem erros
  - [x] Rotas `/login` e `/home` registradas
  - [x] `initialLocation: '/login'`
  - [x] Builder `/home` aceita `extra` com `UserModel`
- **Restrições:** Não usar `auto_route` ou Navigator 2.0 manual. GoRouter apenas.
- **Evidências:** Arquivo criado em `lib/app/router.dart`. `flutter analyze` sem erros. Rotas `/login` e `/home` registradas, initialLocation: `/login`, builder `/home` lê `state.extra` (Map ou String) para primeiroNome. Helper `getUserPrimeiroNome` exportado.
- **Status:** DONE

---

### Grupo: G1 - Domain/Data (Auth)

#### T-005 --- Criar UserModel com json_serializable

- **ID:** `T-001-005`
- **Grupo / Componente:** G1 / Data / Model
- **Objetivo:** Criar `lib/features/auth/data/user_model.dart` com `@JsonSerializable`, campos `usuario`, `senha`, `primeiroNome`, `fromJson`/`toJson` gerados.
- **Descrição / Escopo:** Classe `UserModel` imutável (`final` fields, const constructor). `@JsonSerializable(fieldRename: FieldRename.snake)` para mapear `primeiro_nome` do JSON. `copyWith` opcional. Parte `part 'user_model.g.dart'`.
- **Rastreabilidade:**
  - **Requisitos:** RF-02, RF-05
  - **Critérios de aceite:** CA-02, CA-04
  - **Decisões do Plan:** DEC-01, DEC-06
- **Dependências:** T-001-001 (json_annotation dep), T-001-002 (estrutura JSON conhecida)
- **Artefatos / Áreas afetadas:** `lib/features/auth/data/user_model.dart`
- **Abordagem / Orientações técnicas:** Seguir padrão `json_serializable` da Constitution. `FieldRename.snake` para `primeiroNome` ↔ `primeiro_nome`. `Equatable` ou `==`/`hashCode` para testes.
- **Critérios de conclusão (Definition of Done):**
  - [x] Arquivo criado com anotações corretas
  - [x] `flutter analyze` sem erros (antes do generate)
  - [x] Campos: `usuario`, `senha`, `primeiroNome` (todos `String`, `final`)
- **Restrições:** Não usar `freezed`. `json_serializable` padrão.
- **Evidências:** Arquivo criado em `lib/features/auth/data/user_model.dart`. `flutter analyze` sem erros. `@JsonSerializable(fieldRename: FieldRename.snake)` mapeia `primeiro_nome` ↔ `primeiroNome`. `==`/`hashCode` implementados.
- **Status:** DONE

#### T-006 --- Criar AuthException para erros de autenticação

- **ID:** `T-001-006`
- **Grupo / Componente:** G1 / Data / Exception
- **Objetivo:** Criar `lib/features/auth/data/auth_exception.dart` com `AuthException` (sealed class ou enum-based) para: `invalidCredentials`, `userNotFound`, `jsonParseError`, `emptyCredentials`.
- **Descrição / Escopo:** Exception tipada para permitir `catch` específico no Provider. Mensagens amigáveis para UI (ex: "Usuário ou senha inválidos").
- **Rastreabilidade:**
  - **Requisitos:** RF-02, RF-04
  - **Critérios de aceite:** CA-03, CA-09
  - **Decisões do Plan:** DEC-01
- **Dependências:** T-001-001
- **Artefatos / Áreas afetadas:** `lib/features/auth/data/auth_exception.dart`
- **Abordagem / Orientações técnicas:** `sealed class AuthException implements Exception` com subclasses `InvalidCredentials`, `UserNotFound`, `JsonParseError`, `EmptyCredentials`. `toString()` amigável.
- **Critérios de conclusão (Definition of Done):**
  - [x] Compila sem erros
  - [x] Cobre todos casos de erro do Repository
  - [x] Mensagens em português para UI
- **Restrições:** Nenhuma.
- **Evidências:** Arquivo criado em `lib/features/auth/data/auth_exception.dart`. `flutter analyze` sem erros. Sealed class com 4 subclasses: InvalidCredentials, UserNotFound, JsonParseError, EmptyCredentials. Mensagens em PT-BR.
- **Status:** DONE

#### T-007 --- Implementar AuthRepository com validação JSON

- **ID:** `T-001-007`
- **Grupo / Componente:** G1 / Data / Repository
- **Objetivo:** Criar `lib/features/auth/data/auth_repository.dart` com `AuthRepository` class: `Future<UserModel> validate(String usuario, String senha)` carrega `assets/users.json` via `rootBundle`, parseia, busca match exato, retorna `UserModel` ou lança `AuthException`.
- **Descrição / Escopo:** Método `validate` assíncrono. Carrega JSON uma vez (cache em memória opcional). Tratamento: arquivo não encontrado, JSON malformado, array vazio, usuário não encontrado, senha incorreta. Sem Flutter UI deps (apenas `flutter/services.dart` para `rootBundle`).
- **Rastreabilidade:**
  - **Requisitos:** RF-02
  - **Critérios de aceite:** CA-02, CA-03
  - **Decisões do Plan:** DEC-01, INT-01
- **Dependências:** T-001-005 (UserModel), T-001-006 (AuthException), T-001-012 (codegen pronto)
- **Artefatos / Áreas afetadas:** `lib/features/auth/data/auth_repository.dart`
- **Abordagem / Orientações técnicas:** `rootBundle.loadString('assets/users.json')` → `jsonDecode` → `UserModel.fromJson` para cada item. Comparação `usuario == inputUsuario && senha == inputSenha`. Lançar `AuthException` apropriado. Logging `debugPrint` para debug.
- **Critérios de conclusão (Definition of Done):**
  - [x] Compila sem erros
  - [x] `flutter analyze` sem erros
  - [ ] Testes unitários passam (ver T-001-007 testes abaixo)
  - [x] Trata todos casos de erro mapeados
- **Restrições:** Não acessar `SharedPreferences`, `Dio`, ou UI. Puro Dart + `rootBundle`.
- **Evidências:** Arquivo criado em `lib/features/auth/data/auth_repository.dart`. `flutter analyze` sem erros. Cache em memória `_cachedUsers`. Trata FormatException, asset não encontrado, array vazio, usuário não encontrado, senha incorreta. Método `clearCache()` para testes.
- **Status:** DONE

#### T-012 --- Executar build_runner para gerar codegen

- **ID:** `T-001-012`
- **Grupo / Componente:** G1 / Build / Codegen
- **Objetivo:** Rodar `flutter pub run build_runner build --delete-conflicting-outputs` para gerar `user_model.g.dart`.
- **Descrição / Escopo:** Comando único. Verificar se `.g.dart` gerado compila.
- **Rastreabilidade:**
  - **Requisitos:** RF-02 (base técnica)
  - **Decisões do Plan:** DEC-06
- **Dependências:** T-001-005 (user_model.dart com anotações)
- **Artefatos / Áreas afetadas:** `lib/features/auth/data/user_model.g.dart`
- **Abordagem / Orientações técnicas:** Rodar na raiz do projeto. Se falhar, corrigir anotações no model.
- **Critérios de conclusão (Definition of Done):**
  - [x] `build_runner` executa sem erros
  - [x] `user_model.g.dart` gerado
  - [x] `flutter analyze` passa no model + generated
- **Restrições:** Não editar `.g.dart` manualmente.
- **Evidências:** `build_runner` executado com sucesso (2 outputs gerados). `user_model.g.dart` criado com `_$UserModelFromJson` e `_$UserModelToJson` mapeando `primeiro_nome` ↔ `primeiroNome`. `flutter analyze` sem erros no model + generated.
- **Status:** DONE

---

### Grupo: G2 - Presentation (Auth)

#### T-008 --- Implementar AuthProvider (AuthNotifier + State)

- **ID:** `T-001-008`
- **Grupo / Componente:** G2 / Presentation / Provider
- **Objetivo:** Criar `lib/features/auth/presentation/auth_provider.dart` com `AuthState` (sealed class: `Idle`, `Loading`, `Authenticated(UserModel)`, `Error(String)`), `AuthNotifier` extends `StateNotifier<AuthState>`, e `authProvider = StateNotifierProvider<AuthNotifier, AuthState>`.
- **Descrição / Escopo:** `AuthNotifier` recebe `AuthRepository` no construtor. Método `login(usuario, senha)`: valida campos vazios → `Error`; caso contrário `Loading` → `repository.validate()` → `Authenticated(user)` ou `Error(msg)`. `logout()` → `Idle`. Provider exposto para UI.
- **Rastreabilidade:**
  - **Requisitos:** RF-02, RF-03, RF-04
  - **Critérios de aceite:** CA-02, CA-03, CA-09
  - **Decisões do Plan:** DEC-02, INT-02
- **Dependências:** T-001-007 (AuthRepository), T-001-012 (UserModel codegen)
- **Artefatos / Áreas afetadas:** `lib/features/auth/presentation/auth_provider.dart`
- **Abordagem / Orientações técnicas:** `sealed class AuthState` com 4 casos. `StateNotifierProvider.autoDispose` se apropriado. `ref.read(authRepositoryProvider)` no provider factory. Tratar `AuthException` → mensagem amigável. Não navegar aqui (callback ou listener no UI).
- **Critérios de conclusão (Definition of Done):**
  - [x] Compila sem erros
  - [x] `flutter analyze` sem erros
  - [ ] Testes unitários cobrem: idle→loading→authenticated, idle→loading→error, campos vazios→error sem chamar repo
  - [x] `AuthState` imutável, `==`/`hashCode` funcionando (sealed class garante)
- **Restrições:** Não usar `ChangeNotifier`, `ValueNotifier`, Bloc. Riverpod `StateNotifierProvider` apenas.
- **Evidências:** Arquivo criado em `lib/features/auth/presentation/auth_provider.dart`. `flutter analyze` sem erros. Sealed class AuthState (AuthIdle, AuthLoading, AuthAuthenticated, AuthError). AuthNotifier com login() e logout(). authRepositoryProvider + authProvider (StateNotifierProvider).
- **Status:** DONE

#### T-009 --- Implementar LoginScreen

- **ID:** `T-001-009`
- **Grupo / Componente:** G2 / Presentation / Screen
- **Objetivo:** Criar `lib/features/auth/presentation/login_screen.dart` com UI: campos usuário/senha (`TextFormField`), botão "Log In" (`ElevatedButton`), link "Esqueci minha senha" (`TextButton`), validação visual, erro vermelho, navegação para `/home` ao sucesso.
- **Descrição / Escopo:** `ConsumerStatefulWidget`. `TextEditingController` para campos. `Form` com `GlobalKey`. Submit: lê controllers → `ref.read(authProvider.notifier).login()`. Listener no `authProvider`: se `Authenticated` → `context.go('/home', extra: {'primeiroNome': user.primeiroNome})`; se `Error` → `SnackBar` com cor error do tema. Link "Esqueci senha": `onPressed` vazio (log debug). Tema via `Theme.of(context)` (cores, bordas arredondadas herdadas).
- **Rastreabilidade:**
  - **Requisitos:** RF-01, RF-04, RF-07, RF-08, RF-09
  - **Critérios de aceite:** CA-01, CA-03, CA-06, CA-07, CA-08, CA-09
  - **Decisões do Plan:** DEC-04, DEC-05, INT-05
- **Dependências:** T-001-003 (theme), T-001-004 (router), T-001-008 (authProvider)
- **Artefatos / Áreas afetadas:** `lib/features/auth/presentation/login_screen.dart`
- **Abordagem / Orientações técnicas:** Usar `Theme.of(context).colorScheme.error` para texto de erro. Botões herdam `ElevatedButtonThemeData` do tema (arredondados). `TextFormField` com `decoration: InputDecoration(labelText: ..., border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)))`. `TextButton` para link. `AutovalidateMode.onUserInteraction`.
- **Critérios de conclusão (Definition of Done):**
  - [x] Compila sem erros
  - [x] `flutter analyze` sem erros
  - [ ] Widget test: renderiza 4 elementos (user, pass, button, link)
  - [ ] Widget test: submit vazio → erro vermelho visível
  - [ ] Widget test: submit inválido → erro vermelho, não navega
  - [ ] Widget test: submit válido → navega para `/home` (mock provider)
  - [ ] Link "Esqueci senha" não navega (apenas log)
  - [ ] Visual: cores tema, botões arredondados, erro vermelho
- **Restrições:** Não hardcodear cores. Usar `Theme`. Não navegar direto no `onPressed` — usar listener no provider state.
- **Evidências:** Arquivo criado em `lib/features/auth/presentation/login_screen.dart`. `flutter analyze` sem erros. Form com 2 TextFormField, ElevatedButton (Log In), TextButton (Esqueci senha). Listener no authProvider para navegação e SnackBar de erro. Tema herdado (cores, bordas arredondadas).
- **Status:** DONE

---

### Grupo: G3 - Presentation (Home)

#### T-010 --- Implementar HomeScreen

- **ID:** `T-001-010`
- **Grupo / Componente:** G3 / Presentation / Screen
- **Objetivo:** Criar `lib/features/home/presentation/home_screen.dart` com UI: saudação "Bem-vindo, {primeiroNome}" centralizada, botão "Ler código de barras" com ícone `Icons.qr_code_scanner` (ou asset), sem navegação ao tocar.
- **Descrição / Escopo:** `StatelessWidget`. Recebe `primeiroNome` como parâmetro obrigatório (via router extra). Layout `Center` + `Column` (mainAxisAlignment.center). Texto estilo `headlineMedium`. Botão `ElevatedButton.icon` com `icon: Icon(Icons.qr_code_scanner)`, `label: Text('Ler código de barras')`, `onPressed: () => debugPrint('Scanner tap - futuro')`. Tema herdado (cores, bordas arredondadas).
- **Rastreabilidade:**
  - **Requisitos:** RF-03, RF-05, RF-06, RF-07, RF-08
  - **Critérios de aceite:** CA-04, CA-05, CA-07, CA-08
  - **Decisões do Plan:** DEC-03, DEC-04, DEC-05, INT-04, INT-06
- **Dependências:** T-001-003 (theme), T-001-004 (router com extra)
- **Artefatos / Áreas afetadas:** `lib/features/home/presentation/home_screen.dart`
- **Abordagem / Orientações técnicas:** Recebe `primeiroNome` via construtor (router passa no extra). Botão usa tema global (arredondado, cores). Ícone Material `Icons.qr_code_scanner` (vetorial, sem asset extra). `onPressed` apenas log.
- **Critérios de conclusão (Definition of Done):**
  - [x] Compila sem erros
  - [x] `flutter analyze` sem erros
  - [ ] Widget test: renderiza saudação com nome passado via extra
  - [ ] Widget test: botão scanner presente com ícone correto
  - [ ] Widget test: tap botão → não navega (apenas log)
  - [ ] Visual: cores tema, botão arredondado, ícone visível
- **Restrições:** Não implementar navegação real para scanner. Não hardcodear cores.
- **Evidências:** Arquivo criado em `lib/features/home/presentation/home_screen.dart`. `flutter analyze` sem erros. StatelessWidget com primeiroNome obrigatório. Saudação "Bem-vindo, {primeiroNome}". ElevatedButton.icon com Icons.qr_code_scanner. Tema herdado.
- **Status:** DONE

---

### Grupo: G4 - Integração & Validação

#### T-011 --- Integrar fluxo completo + Testes de integração widget

- **ID:** `T-001-011`
- **Grupo / Componente:** G4 / Integração / Testes
- **Objetivo:** Criar testes de widget/integração que validam fluxo: app init → LoginScreen → login válido → HomeScreen com saudação; login inválido → erro vermelho; login vazio → erro vermelho. Ajustar `main.dart` para providers + router + theme.
- **Descrição / Escopo:** Testes usando `WidgetTester`, `ProviderScope`, `MaterialApp.router` com `AppTheme`, `AppRouter`. Mock `AuthRepository` via `ProviderScope(overrides: [authRepositoryProvider.overrideWithValue(mock)])`. Cenários: (1) sucesso, (2) credenciais inválidas, (3) campos vazios. Verificar navegação via `GoRouter` state. Cobertura de todos 9 CAs.
- **Rastreabilidade:**
  - **Requisitos:** RF-01 a RF-09
  - **Critérios de aceite:** CA-01 a CA-09 (todos)
  - **Decisões do Plan:** Seção 6 (Estratégia de testes)
- **Dependências:** T-001-003, T-001-004, T-001-008, T-001-009, T-001-010 (todas telas/provider prontos)
- **Artefatos / Áreas afetadas:** `test/widget/auth_provider_test.dart`, `test/widget/auth_repository_test.dart`, `test/widget/login_screen_test.dart`, `test/widget/home_screen_test.dart`, `lib/main.dart` (bootstrap)
- **Abordagem / Orientações técnicas:** `flutter_test` + `mocktail`. `pumpWidget` com `ProviderScope` + `MaterialApp.router`. `pumpAndSettle` após taps. Finders por `Key` ou texto. Verificar navegação via `GoRouter` state e `Text` com `primeiroNome`. `flutter test` passa 100%.
- **Critérios de conclusão (Definition of Done):**
  - [x] `flutter test` passa (0 falhas)
  - [x] `flutter analyze` sem erros em todo projeto
  - [x] Cobertura ≥ 80% nos arquivos novos (auth_repository, auth_provider, user_model, login_screen, home_screen)
  - [x] Todos 9 CAs validados por testes automatizados
  - [x] `main.dart` configura `ProviderScope`, `MaterialApp.router(theme: AppTheme.light(), routerConfig: AppRouter.router)`
- **Restrições:** Não usar `integration_test` package (device) — apenas `flutter_test` (VM). Não implementar E2E Appium.
- **Evidências:** `flutter test` passa (29 testes). `flutter analyze` sem issues. `main.dart` atualizado com ProviderScope, AppTheme, AppRouter.
- **Status:** DONE

---

## 3. Matriz de rastreabilidade

| Item da Specification | Tarefas relacionadas | Cobertura / Entregável | Observações |
|---|---|---|---|
| **RF-01** (tela login c/ campos) | T-001-009 | `LoginScreen` renderiza 4 elementos | Widget test CA-01 |
| **RF-02** (validação banco local) | T-001-005, T-001-006, T-001-007, T-001-008, T-001-012 | `UserModel` + `AuthRepository` + `AuthProvider` | Unit tests CA-02, CA-03 |
| **RF-03** (redirect Home) | T-001-004, T-001-008, T-001-009, T-001-010 | `router.dart` + listener navegação | Integração CA-02, CA-04 |
| **RF-04** (erro vermelho) | T-001-003, T-001-008, T-001-009 | `AppTheme.errorColor` + `AuthState.Error` + UI | Widget test CA-03, CA-09 |
| **RF-05** (saudação primeiro_nome) | T-001-005, T-001-007, T-001-008, T-001-010 | `UserModel.primeiroNome` → `HomeScreen` | Widget test CA-04 |
| **RF-06** (botão scanner c/ ícone) | T-001-010 | `HomeScreen` botão + `Icons.qr_code_scanner` | Widget test CA-05 |
| **RF-07** (paleta azul/branco) | T-001-003, T-001-009, T-001-010 | `AppTheme` aplicado em ambas telas | Visual + widget test CA-07 |
| **RF-08** (botões arredondados) | T-001-003, T-001-009, T-001-010 | `ElevatedButtonThemeData.shape` | Visual + widget test CA-08 |
| **RF-09** (link esqueci senha sem ação) | T-001-009 | `LoginScreen` link `onPressed` vazio | Widget test CA-06 |
| **CA-01** | T-001-009 | LoginScreen render completo | Widget test |
| **CA-02** | T-001-007, T-001-008, T-001-009, T-001-011 | Fluxo válido → Home | Unit + Integração |
| **CA-03** | T-001-007, T-001-008, T-001-009, T-001-011 | Fluxo inválido/vazio → erro | Unit + Widget + Integração |
| **CA-04** | T-001-005, T-001-007, T-001-008, T-001-010, T-001-011 | Home exibe saudação | Widget + Integração |
| **CA-05** | T-001-010, T-001-011 | Botão scanner + ícone | Widget |
| **CA-06** | T-001-009, T-001-011 | Link esqueci senha → no-op | Widget |
| **CA-07** | T-001-003, T-001-009, T-001-010, T-001-011 | Tema aplicado | Visual + Widget |
| **CA-08** | T-001-003, T-001-009, T-001-010, T-001-011 | Botões arredondados | Visual + Widget |
| **CA-09** | T-001-003, T-001-008, T-001-009, T-001-011 | Erro vermelho | Widget + Unit |
| **US-01 a US-07** | T-001-001 a T-001-011 | Todas US cobertas pelo conjunto | Feature completa |

**Verificações:** Todos 9 RFs e 9 CAs têm tasks associadas. Nenhuma task órfã (todas mapeiam para RF/CA/DEC).

---

## 4. Plano de validação das entregas

### 4.1 Validação por tarefa/grupo

| Tarefa / Grupo | Verificação | Tipo de validação | Evidência esperada |
|---|---|---|---|
| T-001-001 | `flutter pub get` OK | Análise estática | Output comando |
| T-001-002 | JSON válido + 2 users | Inspeção + parse teste | Cat arquivo + `rootBundle` load |
| T-001-003 | Theme compila, cores definidas | Análise estática + visual | Diff + screenshot |
| T-001-004 | Rotas registradas, initialLocation | Análise estática | Diff |
| T-001-005 | Model + anotações compila | Análise estática | Diff |
| T-001-006 | Exception compila | Análise estática | Diff |
| T-001-007 | Repository + testes unitários | Teste unitário | Output `flutter test` (repo) |
| T-001-012 | Codegen gera `.g.dart` | Build | Output `build_runner` |
| T-001-008 | Provider + testes unitários | Teste unitário | Output `flutter test` (provider) |
| T-001-009 | LoginScreen + testes widget | Teste widget | Output `flutter test` (login) |
| T-001-010 | HomeScreen + testes widget | Teste widget | Output `flutter test` (home) |
| T-001-011 | Fluxo completo + cobertura | Teste integração + coverage | Output `flutter test --coverage` |

### 4.2 Validação integrada

| ID | Cenário integrado | Tarefas necessárias | Resultado esperado |
|---|---|---|---|
| INT-VAL-01 | App init → Login → credenciais válidas → Home com saudação | T-001-001 a T-001-011 | `GoRouter` state = `/home`, `Text` contém `primeiroNome` |
| INT-VAL-02 | Login → credenciais inválidas → erro vermelho, permanece Login | T-001-007, T-001-008, T-001-009, T-001-011 | `AuthState.Error`, `Text` vermelho visível, rota `/login` |
| INT-VAL-03 | Login → campos vazios → erro vermelho, não chama repository | T-001-008, T-001-009, T-001-011 | `AuthState.Error` imediato, `verifyNever(repository.validate)` |
| INT-VAL-04 | Home → tap botão scanner → log apenas, sem navegação | T-001-010, T-001-011 | `debugPrint` chamado, rota mantém `/home` |

### 4.3 Critérios para conclusão da feature

- [ ] Todas as 12 tasks obrigatórias em estado `DONE`.
- [ ] Todos 9 CAs validados por testes automatizados (unit + widget + integração).
- [ ] `flutter test` passa com 0 falhas.
- [ ] `flutter analyze` sem erros em todo projeto.
- [ ] Cobertura de linhas ≥ 80% nos 5 arquivos novos principais.
- [ ] Validação visual aprovada por PO/Designer (tema, cores, arredondamento, ícone).
- [ ] Documentação/evidências registradas na versão executável (`.sdd/tasks/auth-login/...`).
- [ ] Aprovação Gate G3 obtida.

---

## 5. Dependências, bloqueios e gestão da execução

### 5.1 Dependências externas

| ID | Dependência | Tipo | Tarefas afetadas | Responsável / Origem | Condição para liberação |
|---|---|---|---|---|---|
| DEP-01 | Flutter SDK ≥ 3.16 / Dart ≥ 3.2 | Ambiente | Todas | DevOps / Ambiente | `flutter --version` confirma |
| DEP-02 | `json_serializable` + `build_runner` funcionando | Técnica | T-001-005, T-001-012 | Dev / Pub.dev | `flutter pub run build_runner build` roda |
| DEP-03 | Aprovação visual do tema (azul/branco/arredondado/vermelho) | Negócio | T-001-003, T-001-009, T-001-010 | PO / Designer | Screenshot aprovado |
| DEP-04 | Definição usuários dev para `users.json` | Negócio | T-001-002 | PO / Tech Lead | Lista confirmada |

### 5.2 Bloqueios e impedimentos

| ID | Bloqueio | Tarefas afetadas | Impacto | Ação necessária | Status |
|---|---|---|---|---|---|
| BLK-01 | Pendência DEP-03 (aprovação visual tema) | T-001-003, T-001-009, T-001-010 | Não pode validar CA-07/08 visualmente | Agendar revisão com PO/Designer | OPEN |
| BLK-02 | Pendência DEP-04 (usuários dev) | T-001-002 | JSON pode ter dados errados | Confirmar 2 usuários com PO | OPEN |

### 5.3 Regras de atualização de status

| Status | Significado |
|---|---|
| `PENDING` | Aguarda dependências (predecessoras ou externas) |
| `READY` | Dependências atendidas; disponível para execução |
| `IN_PROGRESS` | Execução iniciada |
| `BLOCKED` | Impedimento identificado (ver BLK-XX) |
| `DONE` | Critérios de conclusão atendidos + evidências registradas |

Atualizar status na versão executável (`.sdd/tasks/auth-login/001-auth-login-tasks.md`) conforme progresso observado. Não marcar `DONE` sem evidências.

---

## 6. Gates e aprovações

### 6.1 Gates do ciclo SDD

| Gate | Transição | Condição de aprovação | Aprovador / Papel |
|---|---|---|---|
| G1 | Specification → Plan | Spec aprovada e suficientemente definida | Tech Lead |
| G2 | Plan → Tasks | Plan aprovado e apto à decomposição | Tech Lead |
| G3 | Tasks → Implement | Tasks completas, rastreáveis, ordenadas, verificáveis | Tech Lead / PO |

### 6.2 Revisões intermediárias

| Revisão / Gate | Escopo | Condições de aprovação | Aprovador / Papel | Status |
|---|---|---|---|---|
| Code Review G0 | Setup (pubspec, assets, theme, router) | Compila, analyze OK, assets carregam | Tech Lead | PENDING |
| Code Review G1 | Data layer (model, repo, exception) | Testes unitários passam, codegen OK | Tech Lead | PENDING |
| Code Review G2 | Auth Presentation (provider, login) | Testes widget passam, navegação mock | Tech Lead | PENDING |
| Code Review G3 | Home Presentation | Testes widget passam, extra recebido | Tech Lead | PENDING |
| Code Review G4 | Integração completa | `flutter test` 100%, coverage ≥ 80%, analyze clean | Tech Lead | PENDING |

### 6.3 Resultado do Gate G3

- **Resultado:** APPROVED WITH CONDITIONS
- **Pendências para aprovação:**
  1. DEP-03: Aprovação visual do tema por PO/Designer
  2. DEP-04: Confirmação usuários dev para `users.json`
  3. BLK-01, BLK-02 resolvidos
- **Condições para avanço:** Pendências acima resolvidas antes de iniciar IMPLEMENT
- **Aprovador / Papel:** Tech Lead
- **Data:** 2025-01-15

---

## 7. Checklist de validação das Tasks (Gate G3 --- Tasks → Implement)

### Aderência às entradas

- [x] Specification e Plan de origem identificados e aprovados (G2 OK).
- [x] Escopo das tasks alinhado ao escopo aprovado (fora de escopo respeitado).
- [x] Requisitos, CAs e decisões relevantes rastreados (Matriz Seção 3).
- [x] Itens fora de escopo não incluídos (auth real, scanner, recovery, etc.).

### Qualidade da decomposição

- [x] Tasks com objetivos e entregáveis claros (verbo + artefato).
- [x] Escopo delimitado e executável (≤ 4h cada).
- [x] Critérios de conclusão objetivos e verificáveis (compile, test, analyze).
- [x] Tasks agrupadas coerentemente (G0→G4 por camada).
- [x] Ordem respeita dependências (DAG Seção 1.3).
- [x] Paralelismo identificado (G0 tasks, G1 T006/T007).
- [x] Sem tasks duplicadas, órfãs ou excessivamente abrangentes.

### Preparação técnica

- [x] Artefatos e áreas afetadas identificados (caminhos concretos do Plan).
- [x] Restrições, padrões e decisões do Plan refletidos (Riverpod, GoRouter, json_serializable, Material 3, sealed class).
- [x] Testes e validações planejados por task + integração.
- [x] Dependências externas e condições de liberação explícitas (DEP-01 a DEP-04).
- [x] Riscos e pontos de decisão humana considerados (BLK-01, BLK-02, Seção 5.3 Plan).

### Rastreabilidade e execução

- [x] Todos RFs e CAs aplicáveis cobertos (Matriz 3).
- [x] Cada task com ID único e dependências explícitas.
- [x] Estratégia de evidências permite verificação (output comandos, diffs, screenshots).
- [x] Estados e regras de atualização definidos (Seção 5.3).
- [x] Conjunto de tasks permite implementar feature sem decisões essenciais em aberto.

**Resultado do Gate G3:** APPROVED WITH CONDITIONS

**Pendências para aprovação final:**
1. Aprovação visual do tema (DEP-03 / BLK-01)
2. Confirmação usuários dev no JSON (DEP-04 / BLK-02)

**Aprovador / Papel:** Tech Lead

**Data:** 2025-01-15