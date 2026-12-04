# JustaPharma

[![Flutter](https://img.shields.io/badge/Flutter-3.22+-02569B?logo=flutter&logoColor=white)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-3.8+-0175C2?logo=dart&logoColor=white)](https://dart.dev)
[![Riverpod](https://img.shields.io/badge/Riverpod-2.6-2ABB9C?logo=flutter&logoColor=white)](https://riverpod.dev)
[![GoRouter](https://img.shields.io/badge/GoRouter-14.8-4285F4?logo=googlemaps&logoColor=white)](https://pub.dev/packages/go_router)
[![json_serializable](https://img.shields.io/badge/json_serializable-6.14-3776AB?logo=json&logoColor=white)](https://pub.dev/packages/json_serializable)
[![License](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

> **JustaPharma** — Aplicativo Flutter para consulta de medicamentos e preços com autenticação local.

---

## 📋 Visão Geral

O **JustaPharma** é um aplicativo móvel desenvolvido em Flutter que demonstra uma arquitetura limpa e moderna para autenticação de usuários. O app utiliza um banco de dados local em JSON (`assets/users.json`) para validar credenciais, servindo como base para futuras integrações com APIs reais de consulta de medicamentos e preços.

### Funcionalidades Atuais

- ✅ **Tela de Login** — Formulário com validação de usuário/senha, toggle de visibilidade de senha e feedback visual de erros
- ✅ **Autenticação Local** — Validação contra `assets/users.json` com cache em memória
- ✅ **Gerenciamento de Estado** — Riverpod (`StateNotifierProvider`) com estados tipados (`AuthIdle`, `AuthLoading`, `AuthAuthenticated`, `AuthError`)
- ✅ **Roteamento Declarativo** — GoRouter com navegação baseada em estado (`/login` → `/home`)
- ✅ **Tela Inicial (Home)** — Saudação personalizada + botão "Ler código de barras" (placeholder)
- ✅ **Tema Material 3** — Paleta azul suave, componentes arredondados, tipografia consistente
- ✅ **Tratamento de Erros Tipado** — Exceções customizadas (`InvalidCredentials`, `UserNotFound`, `JsonParseError`)
- ✅ **Testes de Widget** — Cobertura para `AuthRepository`, `AuthNotifier`, `LoginScreen`, `HomeScreen`
- ✅ **Geração de Código** — `json_serializable` + `build_runner` para serialização type-safe

### Usuários de Teste (assets/users.json)

| Usuário | Senha | Nome Exibido |
|---------|-------|--------------|
| `dev` | `123456` | Desenvolvedor |
| `teste` | `teste` | Teste |

---

## 🏗 Arquitetura

```mermaid
graph TB
    subgraph App["JustaPharmaApp"]
        direction TB
        Main[main.dart] --> ProviderScope[ProviderScope]
        ProviderScope --> Router[AppRouter / GoRouter]
        ProviderScope --> Theme[AppTheme]
        Router --> Login[LoginScreen]
        Router --> Home[HomeScreen]
    end

    subgraph Auth["features/auth"]
        direction TB
        Login --> AuthProvider[AuthProvider / AuthNotifier]
        AuthProvider --> AuthRepo[AuthRepository]
        AuthRepo --> UserModel[UserModel + json_serializable]
        AuthRepo --> UsersJSON[(assets/users.json)]
        AuthProvider --> AuthExceptions[AuthException hierarchy]
    end

    subgraph Home["features/home"]
        Home --> Greeting[Saudação personalizada]
        Home --> ScannerBtn[Botão Scanner QR - futuro]
    end

    style App fill:#e3f2fd,stroke:#1565c0
    style Auth fill:#fff3e0,stroke:#ef6c00
    style Home fill:#e8f5e9,stroke:#2e7d32
```

### Estrutura de Pastas

```
lib/
├── main.dart                          # Entry point + ProviderScope
├── app/
│   └── router.dart                    # GoRouter config (/login, /home)
├── core/
│   └── theme/
│       └── app_theme.dart             # ThemeData Material 3 customizado
└── features/
    ├── auth/
    │   ├── data/
    │   │   ├── user_model.dart        # @JsonSerializable
    │   │   ├── user_model.g.dart      # Gerado por build_runner
    │   │   ├── auth_repository.dart   # Validação contra assets/users.json
    │   │   └── auth_exception.dart    # Exceções tipadas
    │   └── presentation/
    │       ├── auth_provider.dart     # StateNotifierProvider + AuthState
    │       └── login_screen.dart      # ConsumerStatefulWidget (Form + Riverpod)
    └── home/
        └── presentation/
            └── home_screen.dart       # StatelessWidget (saudação + botão)
```

---

## 🛠 Stack Tecnológico

| Categoria | Tecnologia | Versão | Uso |
|-----------|------------|--------|-----|
| **Framework** | Flutter | ≥ 3.22.0 | UI multiplataforma |
| **Linguagem** | Dart | ≥ 3.8.0 < 4.0.0 | Lógica de negócio |
| **Estado** | flutter_riverpod | 2.6.x | StateNotifier + Provider |
| **Roteamento** | go_router | 14.8.x | Navegação declarativa |
| **Serialização** | json_annotation + json_serializable | 4.12 / 6.14 | JSON type-safe |
| **Build** | build_runner | 2.15.x | Geração de código |
| **Linting** | flutter_lints | 5.0.x | Análise estática |
| **Testes** | flutter_test + mocktail | SDK / 1.0.x | Widget + unit tests |

---

## 🚀 Como Buildar e Executar

### Pré-requisitos

- **Flutter SDK** ≥ 3.22.0 (`flutter --version` para verificar)
- **Dart SDK** ≥ 3.8.0 (incluído no Flutter)
- **Android Studio / VS Code** com extensões Flutter/Dart
- **Dispositivo físico** ou **emulador/simulador** configurado

> **Nota:** O projeto usa `publish_to: 'none'` no `pubspec.yaml` — não é destinado a publicação no pub.dev.

### 1. Clonar e Entrar no Projeto

```bash
git clone <url-do-repositorio>
cd justapharma
```

### 2. Instalar Dependências

```bash
flutter pub get
```

### 3. Gerar Código de Serialização (json_serializable)

O modelo `UserModel` usa `@JsonSerializable` — execute o build_runner para gerar `user_model.g.dart`:

```bash
# Geração única
dart run build_runner build

# Ou em modo watch (regenera ao salvar arquivos)
dart run build_runner watch
```

> Se houver conflitos de versão, use `dart run build_runner build --delete-conflicting-outputs`.

### 4. Executar o App

```bash
# Lista dispositivos disponíveis
flutter devices

# Executa no dispositivo padrão (ou especifique com -d <device-id>)
flutter run
```

#### Opções Úteis de Execução

```bash
# Debug com hot reload (padrão)
flutter run

# Release mode (performance real)
flutter run --release

# Especificar dispositivo (ex: chrome, android, ios)
flutter run -d chrome
flutter run -d <android-device-id>

# Com flavor (se configurado futuramente)
flutter run --flavor development
```

### 5. Executar Testes

```bash
# Todos os testes (unit + widget)
flutter test

# Com cobertura
flutter test --coverage

# Apenas um arquivo de teste
flutter test test/widget/auth_provider_test.dart

# Verbose
flutter test -v
```

### 6. Análise Estática

```bash
# Verifica erros, warnings e estilo
flutter analyze

# Formatação automática
dart format .
```

### 7. Build de Produção

```bash
# Android APK
flutter build apk --release

# Android App Bundle (Play Store)
flutter build appbundle --release

# iOS (requer macOS + Xcode)
flutter build ios --release

# Web
flutter build web --release
```

---

## 🧪 Testes — Estrutura e Cobertura

```
test/widget/
├── auth_provider_test.dart      # AuthNotifier: estados, transições, mocks
├── auth_repository_test.dart    # AuthRepository: validação, cache, exceções
├── login_screen_test.dart       # LoginScreen: UI, validação, navegação
└── home_screen_test.dart        # HomeScreen: saudação, botão, app bar
```

### Cenários Testados

| Arquivo | Cenários Principais |
|---------|---------------------|
| `auth_provider_test.dart` | Estado inicial `AuthIdle`; login válido → `AuthAuthenticated`; credenciais inválidas → `AuthError`; campos vazios → erro imediato (sem chamar repo); `UserNotFound`; `JsonParseError`; exceção genérica; logout → `AuthIdle` |
| `auth_repository_test.dart` | Carrega usuários do JSON; credenciais válidas; senha errada → `InvalidCredentials`; usuário inexistente → `UserNotFound`; cache em memória |
| `login_screen_test.dart` | Renderiza 4 elementos (user, pass, button, link); erro campos vazios; erro credenciais inválidas; navegação `/home` em sucesso; link "Esqueci senha" não navega; toggle visibilidade senha |
| `home_screen_test.dart` | Saudação com `primeiroNome`; botão scanner com ícone; tap não navega; ícone `waving_hand`; subtitle; AppBar título "Início" |

---

## ⚙️ Configuração de Ambiente

### Variáveis de Ambiente

Nenhuma variável de ambiente obrigatória no momento. O app usa apenas assets locais.

### Assets Necessários

```
assets/
├── users.json          # Banco de usuários (obrigatório)
└── icons/              # Pasta reservada para ícones futuros
```

**assets/users.json** (já incluído):

```json
{
  "users": [
    { "usuario": "dev", "senha": "123456", "primeiro_nome": "Desenvolvedor" },
    { "usuario": "teste", "senha": "teste", "primeiro_nome": "Teste" }
  ]
}
```

> Para adicionar usuários, edite este arquivo e reinicie o app (o cache é limpo ao reiniciar ou via `AuthRepository.clearCache()`).

---

## 🔮 Roadmap / Próximos Passos

- [ ] **Integração com API real** — Substituir `AuthRepository` local por chamada HTTP
- [ ] **Guard de autenticação** — Implementar `redirect` no GoRouter para proteger `/home`
- [ ] **Persistência de sessão** — `shared_preferences` ou `flutter_secure_storage` para "Lembrar-me"
- [ ] **Tela de Scanner** — Implementar leitura de código de barras (`mobile_scanner` ou `barcode_scan2`)
- [ ] **Consulta de Medicamentos** — Busca por nome, princípio ativo, código de barras
- [ ] **Comparação de Preços** — Múltiplas farmácias, histórico de preços
- [ ] **Favoritos / Lista de Compras** — Persistência local + sync na nuvem
- [ ] **Testes de Integração** — `integration_test` em dispositivo real
- [ ] **CI/CD** — GitHub Actions para `flutter analyze`, `flutter test`, build artifacts

---

## 📄 Licença

Este projeto está licenciado sob a **MIT License** — veja o arquivo [LICENSE](LICENSE) para detalhes.

---

## 🤝 Contribuição

1. Faça um **fork** do projeto
2. Crie uma branch: `git checkout -b feature/nova-funcionalidade`
3. Commit suas mudanças: `git commit -m 'feat: adiciona nova funcionalidade'`
4. Push para a branch: `git push origin feature/nova-funcionalidade`
5. Abra um **Pull Request**

### Padrões de Commit (Conventional Commits)

```
feat:     nova funcionalidade
fix:      correção de bug
docs:     documentação
style:    formatação (sem mudança de lógica)
refactor: refatoração de código
test:     adição/correção de testes
chore:    manutenção (deps, build, configs)
```

---

## 📞 Suporte / Contato

- **Issues**: [GitHub Issues](https://github.com/<usuario>/justapharma/issues)
- **Discussões**: [GitHub Discussions](https://github.com/<usuario>/justapharma/discussions)

---

> **Desenvolvido com ❤️ usando Flutter & Dart** — Arquitetura limpa, tipagem forte, testes automatizados.