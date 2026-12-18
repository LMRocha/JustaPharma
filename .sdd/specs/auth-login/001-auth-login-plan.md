# Plan 001 --- Autenticação de Usuário e Tela Inicial

> **Tipo:** Plano técnico SDD\
> **Entrada obrigatória:** Specification aprovada (SPEC-001)\
> **Gate:** Este documento deve ser aprovado no Gate G2 (Plan → Tasks) antes da decomposição em tarefas.

## Metadados

| Campo | Valor |
|---|---|
| ID da Feature | 001 |
| Título | Autenticação de Usuário e Tela Inicial |
| Specification de origem | `.sdd/specs/auth-login/001-auth-login-spec.md` |
| Versão do Plan | 1.0 |
| Status | Draft |
| Responsável pela revisão | Tech Lead / Arquiteto |

---

## 1. Arquitetura e desenho da solução

### 1.1 Visão geral da solução

A solução implementa duas telas principais seguindo a arquitetura **Feature-First com MVVM simplificado, Riverpod e Repository Pattern** definida na Constitution:

1. **Login Screen** — Tela de autenticação com campos usuário/senha, botão "Log In" e link "Esqueci minha senha"
2. **Home Screen** — Tela inicial pós-login com saudação personalizada e botão "Ler código de barras"

**Fluxo principal:**
- Usuário abre app → Login Screen (rota inicial `/login`)
- Preenche credenciais → Submete → AuthProvider valida via AuthRepository
- AuthRepository lê `assets/users.json` e compara credenciais
- Se válido → Navega para Home Screen (`/home`) passando `primeiro_nome`
- Se inválido → Exibe erro em vermelho na Login Screen
- Home Screen exibe saudação + botão scanner (sem navegação)

```mermaid
flowchart TD
    A[Usuário abre app] --> B[LoginScreen /login]
    B --> C[AuthProvider (Riverpod)]
    C --> D[AuthRepository]
    D --> E[(assets/users.json)]
    E --> D
    D --> C
    C -->|Credenciais válidas| F[GoRouter → /home]
    C -->|Credenciais inválidas| G[Erro vermelho na UI]
    F --> H[HomeScreen /home]
    H --> I[Saudação: Bem-vindo, {primeiro_nome}]
    H --> J[Botão Ler código de barras]
    J -->|Sem ação| K[Log debug / futuro]
    B -->|Link Esqueci senha| L[Sem ação / futuro]
```

### 1.2 Componentes, módulos e responsabilidades

| Componente / Módulo | Situação | Responsabilidade | Dependências / Interfaces | Observações |
|---|---|---|---|---|
| `LoginScreen` | Novo | Renderizar UI de login, capturar entrada, disparar evento de login | `AuthProvider`, `GoRouter` | StatelessWidget + ConsumerWidget |
| `HomeScreen` | Novo | Renderizar UI inicial, exibir saudação e botão scanner | `GoRouter` (para navegação futura) | StatelessWidget + ConsumerWidget |
| `AuthProvider` | Novo | Estado de autenticação (idle, loading, success, error), orquestrar login | `AuthRepository`, `Ref` | `StateNotifierProvider<AuthNotifier, AuthState>` |
| `AuthRepository` | Novo | Carregar users.json, validar credenciais, retornar UserModel | `rootBundle` (assets), `UserModel` | Interface pura (sem Flutter) |
| `UserModel` | Novo | Representar dados do usuário (usuario, senha, primeiro_nome) | `json_serializable` | Immutable, `fromJson`/`toJson` |
| `AppRouter` | Alterado | Declarar rotas `/login` e `/home`, redirecionamento inicial | `GoRouter`, `AuthProvider` (para guard futuro) | `router.dart` |
| `AppTheme` | Alterado | Definir paleta azul/branco tons suaves, botões arredondados, erro vermelho | `Material 3`, `ThemeData` | `app_theme.dart` |
| `BarcodeIcon` / Asset | Novo | Imagem/ícone representativo de código de barras no botão | `AssetImage` ou `Icon` | `assets/icons/barcode.png` ou Material Icon |

### 1.3 Organização e impacto no projeto

| Área / Localização | Ação | Finalidade | Requisitos relacionados |
|---|---|---|---|
| `lib/features/auth/data/auth_repository.dart` | Criar | Implementar validação contra JSON local | RF-02, CA-02, CA-03 |
| `lib/features/auth/data/user_model.dart` | Criar | Modelo de dados do usuário com JSON serialization | RF-02, RF-05 |
| `lib/features/auth/presentation/auth_provider.dart` | Criar | Estado e lógica de autenticação (Riverpod) | RF-02, RF-03, RF-04, CA-02, CA-03 |
| `lib/features/auth/presentation/login_screen.dart` | Criar | Tela de login com UI especificada | RF-01, RF-04, RF-07, RF-08, RF-09, CA-01, CA-03, CA-06, CA-07, CA-08, CA-09 |
| `lib/features/home/presentation/home_screen.dart` | Criar | Tela inicial com saudação e botão scanner | RF-03, RF-05, RF-06, RF-07, RF-08, CA-04, CA-05, CA-07, CA-08 |
| `lib/app/router.dart` | Alterar | Adicionar rotas `/login` e `/home`, redirecionamento inicial para `/login` | RF-03, CA-02 |
| `lib/core/theme/app_theme.dart` | Alterar | Configurar paleta azul/branco, botões arredondados, erro vermelho | RF-07, RF-08, RF-04, CA-07, CA-08, CA-09 |
| `assets/users.json` | Criar | Banco local de usuários para validação | RF-02, CA-02, CA-03 |
| `assets/icons/barcode.png` | Criar | Ícone representativo de código de barras | RF-06, CA-05 |
| `pubspec.yaml` | Alterar | Declarar assets (JSON + ícone), dependências `json_serializable`, `flutter_riverpod`, `go_router` | Todos |

### 1.4 Decisões de arquitetura e design

| ID | Tema | Decisão proposta | Alternativas consideradas | Justificativa | Impactos / Trade-offs |
|---|---|---|---|---|---|
| DEC-01 | Persistência local temporária | Arquivo JSON em `assets/users.json` lido via `rootBundle` | `SharedPreferences`, SQLite/Drift, mock hardcoded no código | Simples, versionável, não requer setup, atende "banco local" sem overengineering | Não suporta escrita (read-only); migração futura para backend real exigirá substituir repository |
| DEC-02 | Gerenciamento de estado auth | Riverpod `StateNotifierProvider` com `AuthState` (sealed class: idle, loading, authenticated, error) | `ChangeNotifier`, `ValueNotifier`, Bloc/Cubit | Alinhado à Constitution (Riverpod padrão), tipado, testável, imutável | Requer `freezed` ou sealed class manual; curva de aprendizado se team não conhece |
| DEC-03 | Navegação | GoRouter com rotas declarativas; redirecionamento inicial para `/login` | Navigator 2.0 manual, auto_route | Padrão Constitution, suporta deep links, guards futuros fáceis | Configuração inicial mais verbosa que Navigator 1.0 |
| DEC-04 | Tema visual | `ThemeData` customizado com `ColorScheme` azul/branco, `ElevatedButtonThemeData` com `roundedRectangleBorder`, `InputDecorationTheme` com erro vermelho | Estilos inline por widget, pacote de tema externo | Centralizado, consistente, Material 3 nativo, atende RF-07/08/04 | Requer atenção para não vazar estilos hardcoded nos widgets |
| DEC-05 | Ícone código de barras | Usar `Icons.qr_code_scanner` (Material Icons) ou asset PNG se design customizado | Asset SVG/PNG customizado, `barcode` icon não existe no Material | Material Icons já disponível, vetorial, sem asset extra | Se design exigir visual específico, trocar por asset depois |
| DEC-06 | Validação credenciais | Comparação exata de strings (usuario + senha) no repository; senha em texto puro no JSON | Hash/bcrypt no JSON, validação client-side apenas | Simplicidade temporária; Constitution proíbe segredos no código, mas aceita "temporário para não bloquear" | **Risco de segurança**: não usar em produção; documentado como dívida técnica |

---

## 2. Modelo de dados e informações

### 2.1 Entidades e estruturas de dados

| Entidade / Estrutura | Campo / Atributo | Significado | Obrigatório? | Restrições / Observações |
|---|---|---|---|---|
| `UserModel` | `usuario` | Identificador único de login | Sim | String não vazia, único no JSON |
| `UserModel` | `senha` | Senha em texto puro (temporário) | Sim | String não vazia |
| `UserModel` | `primeiroNome` | Primeiro nome para saudação | Sim | String não vazia, usado na Home |
| `AuthState` (sealed) | `idle` | Estado inicial, aguardando entrada | — | — |
| `AuthState` | `loading` | Validação em andamento | — | — |
| `AuthState` | `authenticated(UserModel)` | Login bem-sucedido, carrega user | — | Contém `primeiroNome` para Home |
| `AuthState` | `error(String message)` | Falha de validação | — | Mensagem exibida em vermelho |
| `users.json` (root) | `users: UserModel[]` | Array de usuários válidos | Sim | Mínimo 1 usuário para dev |

**Exemplo `assets/users.json`:**
```json
{
  "users": [
    { "usuario": "dev", "senha": "123456", "primeiro_nome": "Desenvolvedor" },
    { "usuario": "teste", "senha": "teste", "primeiro_nome": "Teste" }
  ]
}
```

### 2.2 Validação e integridade dos dados

| Dado / Operação | Regra de validação | Comportamento quando inválido | Local / Fronteira de validação |
|---|---|---|---|
| Campo `usuario` (login) | Não vazio | Exibir erro "Usuário é obrigatório" | `LoginScreen` (UI) + `AuthProvider` (submissão) |
| Campo `senha` (login) | Não vazio | Exibir erro "Senha é obrigatória" | `LoginScreen` (UI) + `AuthProvider` (submissão) |
| Par (usuario, senha) | Existir em `users.json` com match exato | Exibir erro "Usuário ou senha inválidos" | `AuthRepository.validate()` |
| `users.json` | Parsável, array `users` não vazio | Erro de inicialização (log + estado error) | `AuthRepository` load (init) |
| `primeiroNome` do user autenticado | Não vazio | Fallback para "Usuário" | `HomeScreen` (render) |

### 2.3 Regras de negócio

- **RN-01:** A autenticação só é bem-sucedida se o par `(usuario, senha)` corresponder exatamente a um registro em `users.json`.
- **RN-02:** Ao autenticar com sucesso, o `primeiroNome` do usuário deve ser disponibilizado para a tela Home.
- **RN-03:** O link "Esqueci minha senha" e o botão "Ler código de barras" não executam nenhuma ação (apenas log de debug opcional).
- **RN-04:** Mensagens de erro de autenticação devem ser exibidas na cor vermelha definida no tema.
- **RN-05:** Botões devem usar `roundedRectangleBorder` com raio ≥ 8dp (suave, sem cantos pontiagudos).

### 2.4 Persistência e ciclo de vida dos dados

- **`users.json`**: Embarcado em `assets/`, somente leitura, versionado no Git. Carregado uma vez na inicialização do `AuthRepository` (lazy ou eager via provider).
- **Estado de autenticação (`AuthState`)**: Em memória, gerenciado pelo Riverpod. Não persiste entre reinicializações do app (sem "Lembrar-me" no escopo).
- **Navegação**: GoRouter gerencia stack; `/login` é rota inicial; `/home` só acessível após auth (guard futuro pode ser adicionado).

---

## 3. Contratos e integrações

### 3.1 Interfaces e contratos

| ID | Interface / Operação | Origem | Destino | Entrada | Saída / Resultado | Falhas / Erros |
|---|---|---|---|---|---|---|
| INT-01 | `AuthRepository.validate(usuario, senha)` | `AuthProvider` | `AuthRepository` | `String usuario`, `String senha` | `UserModel` (se válido) | `AuthException` (credenciais inválidas, JSON inválido, usuário não encontrado) |
| INT-02 | `AuthProvider.login(usuario, senha)` | `LoginScreen` | `AuthProvider` | `String usuario`, `String senha` | `AuthState.authenticated(UserModel)` | `AuthState.error(String)` |
| INT-03 | `GoRouter.go('/home')` | `AuthProvider` (via callback) | `AppRouter` | `UserModel` (extra) | Navegação para `HomeScreen` | — |
| INT-04 | `HomeScreen.build(userPrimeiroNome)` | `GoRouter` | `HomeScreen` | `String primeiroNome` (via `GoRouterState.extra`) | UI renderizada | — |
| INT-05 | `LoginScreen.onForgotPasswordTap()` | `LoginScreen` (UI) | — | — | Log debug / no-op | — |
| INT-06 | `HomeScreen.onScanTap()` | `HomeScreen` (UI) | — | — | Log debug / no-op | — |

### 3.2 Integrações externas

| Integração | Finalidade | Dados / Operações envolvidos | Dependências | Alternativa / Contingência |
|---|---|---|---|---|
| `rootBundle` (Flutter) | Ler `assets/users.json` | `loadString('assets/users.json')` | `flutter` SDK | Fallback para lista hardcoded se asset faltar (log warning) |
| Material Icons | Ícone código de barras | `Icons.qr_code_scanner` | `material` (built-in) | Asset PNG customizado se design exigir |

### 3.3 Compatibilidade e evolução dos contratos

- **`AuthRepository`**: Interface estável; futura substituição por API real manterá assinatura `validate(usuario, senha) -> Future<UserModel>`.
- **`UserModel`**: Campos atuais suficientes; adição de `id`, `email`, `token` no futuro será backward-compatible (campos opcionais).
- **Rotas GoRouter**: `/login` e `/home` fixas; parâmetros via `extra` evitam breaking changes em URL.
- **Tema**: `AppTheme` centralizado; mudanças visuais não quebram contratos de tela.

---

## 4. Decisões, alternativas e trade-offs

| ID | Decisão | Benefícios | Custos / Desvantagens | Riscos | Mitigação |
|---|---|---|---|---|---|
| DEC-01 | JSON em assets como "banco local" | Zero setup, versionável, simples, atende requisito temporário | Read-only, não escala, senha em texto puro | Uso acidental em produção | Documentar como **TEMPORÁRIO** no código e README; issue para substituir por auth real |
| DEC-02 | Riverpod StateNotifier para auth | Tipado, testável, imutável, padrão Constitution | Boilerplate sealed class; curva se team novo | Estado inconsistente se mal implementado | Testes unitários cobrindo transições de estado |
| DEC-03 | GoRouter com `extra` para passar user | Sem parâmetros na URL, type-safe com `GoRouterState.extra` | `extra` não é type-safe em tempo de compilação | Cast incorreto em HomeScreen | Helper `getUserExtra(context)` com assert/runtime check |
| DEC-04 | Tema centralizado com ColorScheme | Consistência visual, manutenção única, Material 3 | Setup inicial verboso | Hardcoded colors vazando em widgets | Lint rule / code review para `Colors.xxx` direto |
| DEC-05 | Sem ação no link/botão futuros | Não bloqueia dev, UI presente para design validation | Usuário vê botão que "não funciona" | Confusão em demo/homologação | Tooltip ou Snackbar "Em desenvolvimento" opcional |
| DEC-06 | `json_serializable` para UserModel | Type-safe, menos boilerplate, padrão Constitution | Build runner step extra | Build falha se JSON mudar | `build_runner watch` no dev; CI valida |

---

## 5. Riscos, premissas e pontos de atenção

### 5.1 Riscos

| ID | Risco | Probabilidade | Impacto | Estratégia de mitigação | Responsável / Papel |
|---|---|---|---|---|---|
| RSK-01 | Senha em texto puro no JSON vazada no build/release | Média | Alto | Não commitar usuários reais; usar apenas dados de dev; CI check para não haver `password` real | DevOps / Tech Lead |
| RSK-02 | `users.json` malformado quebra app na inicialização | Baixa | Alto | Try/catch no repository + estado error amigável + fallback vazio | Dev (implementação) |
| RSK-03 | GoRouter `extra` cast falha em HomeScreen | Baixa | Médio | Helper com `as?` + fallback + assert em debug | Dev (implementação) |
| RSK-04 | Tema não aplicado consistentemente (widgets usam cores hardcoded) | Média | Médio | Code review + `flutter analyze` + documento de guias de estilo | Tech Lead / Team |
| RSK-05 | Riverpod provider não descartado corretamente (memory leak) | Baixa | Baixo | `autoDispose` onde apropriado; testes de integração | Dev (implementação) |

### 5.2 Premissas e dependências

| ID | Tipo | Descrição | Como validar | Impacto se não confirmada |
|---|---|---|---|---|
| PRE-01 | Premissa | Flutter SDK ≥ 3.16, Dart ≥ 3.2 (compatível com Material 3, sealed classes) | `flutter --version` | Ajuste de sintaxe (sealed class → freezed ou enum) |
| PRE-02 | Premissa | `json_serializable` + `build_runner` funcionando no ambiente | `flutter pub run build_runner build` | Gerar `fromJson`/`toJson` manual |
| PRE-03 | Dependência | Assets declarados no `pubspec.yaml` acessíveis via `rootBundle` | `flutter run` carrega JSON sem erro | Caminho incorreto → app crash no init |
| PRE-04 | Premissa | Ícone `Icons.qr_code_scanner` atende requisito visual "imagem representativa" | Validação visual com designer/PO | Criar asset PNG/SVG customizado |

### 5.3 Pontos que exigem atenção humana

- [ ] **Validação visual do tema:** Designer/PO deve aprovar tons de azul, brancos, arredondamento de botões e vermelho de erro em dispositivo/emulador antes de considerar "Done".
- [ ] **Confirmação de "sem ação" nos botões futuros:** PO deve confirmar se link "Esqueci minha senha" e botão "Ler código de barras" devem ter *feedback visual* (ex: Snackbar "Em desenvolvimento") ou ficar totalmente inertes.
- [ ] **Dados de usuário no JSON:** Definir quais usuários de desenvolvimento vão no `users.json` commitado (não usar credenciais reais).

---

## 6. Estratégia de testes e validação

### 6.1 Abordagem geral

Testes focados em **comportamento observável** alinhados aos CAs da Specification. Níveis:
- **Unitário:** `AuthRepository` (validação, parsing JSON), `AuthNotifier` (transições de estado), `UserModel` (serialização).
- **Widget:** `LoginScreen` (render, entrada, erros, navegação), `HomeScreen` (saudação, botão, tema).
- **Integração:** Fluxo login → home via `AuthProvider` + `GoRouter` (teste de integração com `WidgetTester` + `ProviderScope`).
- **Contrato:** `AuthRepository.validate()` assinatura e tipos de retorno/erro.

Não há testes E2E (Appium) nem não-funcionais (perf, segurança) no escopo desta feature.

### 6.2 Cobertura por nível de teste

| Nível / Tipo | Escopo | Cenários principais | Critérios de aceite relacionados |
|---|---|---|---|
| Unitário | `AuthRepository` | 1. JSON válido → lista de users<br>2. JSON inválido → erro<br>3. Credenciais válidas → UserModel<br>4. Credenciais inválidas → AuthException<br>5. Usuario não encontrado → AuthException | CA-02, CA-03 |
| Unitário | `AuthNotifier` / `AuthProvider` | 1. Estado inicial = idle<br>2. Login → loading → authenticated(user)<br>3. Login → loading → error(msg)<br>4. Login com campos vazios → error sem chamar repo | CA-02, CA-03, CA-09 |
| Unitário | `UserModel` | 1. fromJson/toJson roundtrip<br>2. Campos obrigatórios | RF-02, RF-05 |
| Widget | `LoginScreen` | 1. Render: campos, botão, link presentes<br>2. Submissão vazia → erro vermelho<br>3. Submissão inválida → erro vermelho<br>4. Submissão válida → navega para /home<br>5. Link "Esqueci senha" → no-op (ou log)<br>6. Tema: cores, bordas arredondadas, erro vermelho | CA-01, CA-03, CA-06, CA-07, CA-08, CA-09 |
| Widget | `HomeScreen` | 1. Render: saudação com primeiroNome<br>2. Botão scanner presente com ícone<br>3. Tap botão → no-op (ou log)<br>4. Tema: cores, bordas arredondadas | CA-04, CA-05, CA-07, CA-08 |
| Integração | Fluxo completo | 1. App init → LoginScreen<br>2. Login válido → HomeScreen com saudação<br>3. Login inválido → erro e permanece no Login | CA-01, CA-02, CA-03, CA-04 |

### 6.3 Matriz de rastreabilidade

| Requisito / Critério | Cenário de validação | Tipo de teste | Resultado esperado |
|---|---|---|---|
| RF-01 / CA-01 | LoginScreen renderiza todos elementos | Widget | 4 finders (user, pass, button, link) |
| RF-02 / CA-02 | Credenciais válidas → navega Home | Integração | `GoRouter` state = `/home` |
| RF-02, RF-04 / CA-03 | Credenciais inválidas/vazias → erro vermelho | Widget + Unit | `AuthState.error` + Text vermelho visível |
| RF-03, RF-05 / CA-04 | Home exibe "Bem-vindo, {primeiroNome}" | Widget | Text contém primeiroNome do JSON |
| RF-06 / CA-05 | Botão scanner com ícone presente | Widget | `Icon(Icons.qr_code_scanner)` ou Image asset |
| RF-09 / CA-06 | Link esqueci senha → sem navegação | Widget | `GoRouter` não chamado |
| RF-07 / CA-07 | Telas usam paleta azul/branco | Widget + Visual | `ThemeData.colorScheme` aplicado |
| RF-08 / CA-08 | Botões têm bordas arredondadas | Widget + Visual | `ButtonStyle.shape = RoundedRectangleBorder` |
| RF-04 / CA-09 | Mensagens de erro em vermelho | Widget | `TextStyle.color = Theme.errorColor` (vermelho) |

### 6.4 Dados e ambiente de teste

- **`test/assets/users_test.json`**: Fixture com 2 usuários para testes unitários de repository.
- **`ProviderScope` + `MaterialApp` + `GoRouter`**: Wrapper comum para testes de widget/integração.
- **Mock:** `AuthRepository` mockado via `Mocktail` nos testes de `AuthNotifier` e `LoginScreen`.
- **Ambiente:** `flutter test` (VM), sem device físico necessário.

### 6.5 Critérios de conclusão dos testes

- [ ] Todos os 9 CAs cobertos por pelo menos 1 teste automatizado.
- [ ] `flutter test` passa com 0 falhas.
- [ ] `flutter analyze` sem erros (warnings permitidos se justificados).
- [ ] Cobertura de linhas ≥ 80% nos arquivos novos (`auth_repository`, `auth_provider`, `user_model`, `login_screen`, `home_screen`).
- [ ] Validação visual aprovada por PO/Designer (tema, cores, arredondamento, ícone).

---

## 7. Checklist de validação do Plan (Gate G2 --- Plan → Tasks)

### Aderência à Specification

- [x] A solução proposta responde ao problema e ao objetivo descritos na Specification.
- [x] User Stories, requisitos funcionais e critérios de aceite foram considerados.
- [x] Itens fora de escopo foram respeitados (auth real, scanner, recuperação de senha, etc.).
- [x] Questões em aberto que bloqueiam o planejamento foram resolvidas (Seção 7 da Spec).

### Arquitetura e desenho

- [x] Componentes, responsabilidades e dependências estão descritos (Seção 1.2).
- [x] Fluxos e integrações relevantes estão claros (Mermaid + Seção 3.1).
- [x] Impactos sobre elementos existentes foram identificados (router, theme, pubspec).
- [x] Decisões relevantes e alternativas foram justificadas (Seção 1.4 + 4).
- [x] Nenhuma tecnologia ou arquitetura foi imposta sem fundamento no contexto do projeto (Constitution seguida).

### Dados e contratos

- [x] Modelos de dados e regras de negócio necessários estão descritos (Seção 2).
- [x] Validações e integridade dos dados foram consideradas (Seção 2.2).
- [x] Interfaces, contratos e integrações aplicáveis estão definidos (Seção 3).
- [x] Compatibilidade e evolução foram avaliadas quando relevantes (Seção 3.3).

### Riscos e validação

- [x] Riscos, premissas e dependências foram registrados (Seção 5).
- [x] Pontos que exigem decisão ou aprovação humana estão explícitos (Seção 5.3).
- [x] A estratégia de testes é adequada à solução (Seção 6).
- [x] Todos os critérios de aceite possuem cobertura de validação (Matriz 6.3).
- [x] Critérios de conclusão estão definidos (Seção 6.5).

### Preparação para Tasks

- [x] O desenho possui detalhamento suficiente para decomposição em tarefas.
- [x] As tarefas futuras poderão ser relacionadas a componentes, requisitos ou entregáveis identificáveis.
- [x] Dependências e possíveis bloqueios de execução estão identificados (RSK-01 a RSK-05, PRE-01 a PRE-04).
- [x] O documento contém decisões de planejamento, não código ou implementação antecipada.

**Resultado do Gate G2:** Approved with conditions

**Pendências para aprovação:**
1. Validação visual do tema aprovada por PO/Designer (Seção 5.3)
2. Confirmação de feedback visual nos botões "futuro" (Seção 5.3)
3. Definição dos usuários de dev para `users.json` (Seção 5.3)

**Aprovador / Papel:** Tech Lead / Arquiteto

**Data:** 2025-01-15