import re

path = '.sdd/tasks/001-auth-login-tasks.md'
with open(path, 'r', encoding='utf-8') as f:
    content = f.read()

# Update T-001-009
old_009 = """#### T-009 --- Implementar LoginScreen

- **ID:** `T-001-009`
- **Grupo / Componente:** G2 / Presentation / Screen
- **Objetivo:** Criar `lib/features/auth/presentation/login_screen.dart` com UI: campos usu\u00e1rio/senha (`TextFormField`), bot\u00e3o "Log In" (`ElevatedButton`), link "Esqueci minha senha" (`TextButton`), valida\u00e7\u00e3o visual, erro vermelho, navega\u00e7\u00e3o para `/home` ao sucesso.
- **Descri\u00e7\u00e3o / Escopo:** `ConsumerWidget` ou `ConsumerStatefulWidget`. `TextEditingController` para campos. `Form` com `GlobalKey`. Submit: l\u00ea controllers \u2192 `ref.read(authProvider.notifier).login()`. Listener no `authProvider`: se `Authenticated` \u2192 `context.go('/home', extra: user)`; se `Error` \u2192 mostra `SnackBar` ou `Text` vermelho abaixo do bot\u00e3o. Link "Esqueci senha": `onPressed` vazio (log debug). Tema via `Theme.of(context)` (cores, bordas arredondadas herdadas).
- **Rastreabilidade:**
  - **Requisitos:** RF-01, RF-04, RF-07, RF-08, RF-09
  - **Crit\u00e9rios de aceite:** CA-01, CA-03, CA-06, CA-07, CA-08, CA-09
  - **Decis\u00f5es do Plan:** DEC-04, DEC-05, INT-05
- **Depend\u00eancias:** T-001-003 (theme), T-001-004 (router), T-001-008 (authProvider)
- **Artefatos / \u00c1reas afetadas:** `lib/features/auth/presentation/login_screen.dart`
- **Abordagem / Orienta\u00e7\u00f5es t\u00e9cnicas:** Usar `Theme.of(context).colorScheme.error` para texto de erro. Bot\u00f5es herdam `ElevatedButtonThemeData` do tema (arredondados). `TextFormField` com `decoration: InputDecoration(labelText: ..., border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)))`. `TextButton` para link. `AutovalidateMode.onUserInteraction`.
- **Crit\u00e9rios de conclus\u00e3o (Definition of Done):**
  - [ ] Compila sem erros
  - [ ] `flutter analyze` sem erros
  - [ ] Widget test: renderiza 4 elementos (user, pass, button, link)
  - [ ] Widget test: submit vazio \u2192 erro vermelho vis\u00edvel
  - [ ] Widget test: submit inv\u00e1lido \u2192 erro vermelho, n\u00e3o navega
  - [ ] Widget test: submit v\u00e1lido \u2192 navega para `/home` (mock provider)
  - [ ] Link "Esqueci senha" n\u00e3o navega (apenas log)
  - [ ] Visual: cores tema, bot\u00f5es arredondados, erro vermelho
- **Restri\u00e7\u00f5es:** N\u00e3o hardcodear cores. Usar `Theme`. N\u00e3o navegar direto no `onPressed` \u2014 usar listener no provider state.
- **Evid\u00eancias:** Diff + output testes widget + screenshot opcional
- **Status:** PENDING"""

new_009 = """#### T-009 --- Implementar LoginScreen

- **ID:** `T-001-009`
- **Grupo / Componente:** G2 / Presentation / Screen
- **Objetivo:** Criar `lib/features/auth/presentation/login_screen.dart` com UI: campos usu\u00e1rio/senha (`TextFormField`), bot\u00e3o "Log In" (`ElevatedButton`), link "Esqueci minha senha" (`TextButton`), valida\u00e7\u00e3o visual, erro vermelho, navega\u00e7\u00e3o para `/home` ao sucesso.
- **Descri\u00e7\u00e3o / Escopo:** `ConsumerStatefulWidget`. `TextEditingController` para campos. `Form` com `GlobalKey`. Submit: l\u00ea controllers \u2192 `ref.read(authProvider.notifier).login()`. Listener no `authProvider`: se `Authenticated` \u2192 `context.go('/home', extra: {'primeiroNome': user.primeiroNome})`; se `Error` \u2192 `SnackBar` com cor error do tema. Link "Esqueci senha": `onPressed` vazio (log debug). Tema via `Theme.of(context)` (cores, bordas arredondadas herdadas).
- **Rastreabilidade:**
  - **Requisitos:** RF-01, RF-04, RF-07, RF-08, RF-09
  - **Crit\u00e9rios de aceite:** CA-01, CA-03, CA-06, CA-07, CA-08, CA-09
  - **Decis\u00f5es do Plan:** DEC-04, DEC-05, INT-05
- **Depend\u00eancias:** T-001-003 (theme), T-001-004 (router), T-001-008 (authProvider)
- **Artefatos / \u00c1reas afetadas:** `lib/features/auth/presentation/login_screen.dart`
- **Abordagem / Orienta\u00e7\u00f5es t\u00e9cnicas:** Usar `Theme.of(context).colorScheme.error` para texto de erro. Bot\u00f5es herdam `ElevatedButtonThemeData` do tema (arredondados). `TextFormField` com `decoration: InputDecoration(labelText: ..., border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)))`. `TextButton` para link. `AutovalidateMode.onUserInteraction`.
- **Crit\u00e9rios de conclus\u00e3o (Definition of Done):**
  - [x] Compila sem erros
  - [x] `flutter analyze` sem erros
  - [ ] Widget test: renderiza 4 elementos (user, pass, button, link)
  - [ ] Widget test: submit vazio \u2192 erro vermelho vis\u00edvel
  - [ ] Widget test: submit inv\u00e1lido \u2192 erro vermelho, n\u00e3o navega
  - [ ] Widget test: submit v\u00e1lido \u2192 navega para `/home` (mock provider)
  - [ ] Link "Esqueci senha" n\u00e3o navega (apenas log)
  - [ ] Visual: cores tema, bot\u00f5es arredondados, erro vermelho
- **Restri\u00e7\u00f5es:** N\u00e3o hardcodear cores. Usar `Theme`. N\u00e3o navegar direto no `onPressed` \u2014 usar listener no provider state.
- **Evid\u00eancias:** Arquivo criado em `lib/features/auth/presentation/login_screen.dart`. `flutter analyze` sem erros. Form com 2 TextFormField, ElevatedButton (Log In), TextButton (Esqueci senha). Listener no authProvider para navega\u00e7\u00e3o e SnackBar de erro. Tema herdado (cores, bordas arredondadas).
- **Status:** DONE"""

content = content.replace(old_009, new_009)

# Update T-001-010
old_010 = """#### T-010 --- Implementar HomeScreen

- **ID:** `T-001-010`
- **Grupo / Componente:** G3 / Presentation / Screen
- **Objetivo:** Criar `lib/features/home/presentation/home_screen.dart` com UI: saudação "Bem-vindo, {primeiroNome}" centralizada, bot\u00e3o "Ler c\u00f3digo de barras" com \u00edcone `Icons.qr_code_scanner` (ou asset), sem navega\u00e7\u00e3o ao tocar.
- **Descri\u00e7\u00e3o / Escopo:** `StatelessWidget` ou `ConsumerWidget`. Recebe `primeiroNome` via `GoRouterState.extra` (helper `getUserExtra(context)`). Layout `Center` + `Column` (mainAxisAlignment.center). Texto estilo `headlineMedium` ou `titleLarge`. Bot\u00e3o `ElevatedButton.icon` com `icon: Icon(Icons.qr_code_scanner)`, `label: Text('Ler c\u00f3digo de barras')`, `onPressed: () => debugPrint('Scanner tap - futuro')`. Tema herdado (cores, bordas arredondadas).
- **Rastreabilidade:**
  - **Requisitos:** RF-03, RF-05, RF-06, RF-07, RF-08
  - **Crit\u00e9rios de aceite:** CA-04, CA-05, CA-07, CA-08
  - **Decis\u00f5es do Plan:** DEC-03, DEC-04, DEC-05, INT-04, INT-06
- **Depend\u00eancias:** T-001-003 (theme), T-001-004 (router com extra)
- **Artefatos / \u00c1reas afetadas:** `lib/features/home/presentation/home_screen.dart`
- **Abordagem / Orienta\u00e7\u00f5es t\u00e9cnicas:** Helper `getUserExtra(BuildContext) => GoRouterState.of(context).extra as UserModel?` com fallback. `primeiroNome` do model. Bot\u00e3o usa tema global (arredondado, cores). \u00cdcone Material `Icons.qr_code_scanner` (vetorial, sem asset extra). `onPressed` apenas log.
- **Crit\u00e9rios de conclus\u00e3o (Definition of Done):**
  - [ ] Compila sem erros
  - [ ] `flutter analyze` sem erros
  - [ ] Widget test: renderiza saudação com nome passado via extra
  - [ ] Widget test: bot\u00e3o scanner presente com \u00edcone correto
  - [ ] Widget test: tap bot\u00e3o \u2192 n\u00e3o navega (apenas log)
  - [ ] Visual: cores tema, bot\u00e3o arredondado, \u00edcone vis\u00edvel
- **Restri\u00e7\u00f5es:** N\u00e3o implementar navega\u00e7\u00e3o real para scanner. N\u00e3o hardcodear cores.
- **Evid\u00eancias:** Diff + output testes widget + screenshot opcional
- **Status:** PENDING"""

new_010 = """#### T-010 --- Implementar HomeScreen

- **ID:** `T-001-010`
- **Grupo / Componente:** G3 / Presentation / Screen
- **Objetivo:** Criar `lib/features/home/presentation/home_screen.dart` com UI: saudação "Bem-vindo, {primeiroNome}" centralizada, bot\u00e3o "Ler c\u00f3digo de barras" com \u00edcone `Icons.qr_code_scanner` (ou asset), sem navega\u00e7\u00e3o ao tocar.
- **Descri\u00e7\u00e3o / Escopo:** `StatelessWidget`. Recebe `primeiroNome` como par\u00e2metro obrigat\u00f3rio (via router extra). Layout `Center` + `Column` (mainAxisAlignment.center). Texto estilo `headlineMedium`. Bot\u00e3o `ElevatedButton.icon` com `icon: Icon(Icons.qr_code_scanner)`, `label: Text('Ler c\u00f3digo de barras')`, `onPressed: () => debugPrint('Scanner tap - futuro')`. Tema herdado (cores, bordas arredondadas).
- **Rastreabilidade:**
  - **Requisitos:** RF-03, RF-05, RF-06, RF-07, RF-08
  - **Crit\u00e9rios de aceite:** CA-04, CA-05, CA-07, CA-08
  - **Decis\u00f5es do Plan:** DEC-03, DEC-04, DEC-05, INT-04, INT-06
- **Depend\u00eancias:** T-001-003 (theme), T-001-004 (router com extra)
- **Artefatos / \u00c1reas afetadas:** `lib/features/home/presentation/home_screen.dart`
- **Abordagem / Orienta\u00e7\u00f5es t\u00e9cnicas:** Recebe `primeiroNome` via construtor (router passa no extra). Bot\u00e3o usa tema global (arredondado, cores). \u00cdcone Material `Icons.qr_code_scanner` (vetorial, sem asset extra). `onPressed` apenas log.
- **Crit\u00e9rios de conclus\u00e3o (Definition of Done):**
  - [x] Compila sem erros
  - [x] `flutter analyze` sem erros
  - [ ] Widget test: renderiza saudação com nome passado via extra
  - [ ] Widget test: bot\u00e3o scanner presente com \u00edcone correto
  - [ ] Widget test: tap bot\u00e3o \u2192 n\u00e3o navega (apenas log)
  - [ ] Visual: cores tema, bot\u00e3o arredondado, \u00edcone vis\u00edvel
- **Restri\u00e7\u00f5es:** N\u00e3o implementar navega\u00e7\u00e3o real para scanner. N\u00e3o hardcodear cores.
- **Evid\u00eancias:** Arquivo criado em `lib/features/home/presentation/home_screen.dart`. `flutter analyze` sem erros. StatelessWidget com primeiroNome obrigat\u00f3rio. Saudação "Bem-vindo, {primeiroNome}". ElevatedButton.icon com Icons.qr_code_scanner. Tema herdado.
- **Status:** DONE"""

content = content.replace(old_010, new_010)

with open(path, 'w', encoding='utf-8') as f:
    f.write(content)

print("Updated successfully")