# Plano de teste - Execução E2E (Android)

**Feature:** Autenticação de Usuário e Tela Inicial (`auth-login`)  
**Dispositivo alvo:** `emulator-5554` (Android_11)  
**Arquivo de casos de teste:** `.sdd/skills/e2e/mobile-android-test-executor/input/casos-de-testes/auth-login.md`  
**Ferramenta de execução:** FlutterProbe (MCP `mcp__flutter_probe`)  
**App:** `com.justapharma.justapharma` (APK: `build/app/outputs/apk/debug/app-debug.apk`)  
**Config:** `probe.yaml` (platform: android, agent port 48686, recipes `tests/`, reports `reports/`)

---

## 1. Pré-condições (validadas antes da execução)

| # | Pré-condição | Status | Evidência |
|---|--------------|--------|-----------|
| 1 | ID do dispositivo informado | OK | `emulator-5554` |
| 2 | Dispositivo disponível via adb | OK | `emulator-5554 device` |
| 3 | Arquivo de casos de teste presente | OK | `input/casos-de-testes/auth-login.md` (19 cenários) |
| 4 | APK compilado disponível | OK | `build/app/outputs/apk/debug/app-debug.apk` |
| 5 | FlutterProbe configurado (`probe.yaml`) | OK | `doctor` passou (config, tests, flutter, adb, devices) |
| 6 | Banco local `assets/users.json` com usuários válidos | OK | `dev`/`123456`, `teste`/`teste` |

> Observação: os arquivos de referência (`references/`) e templates (`templates/`) da skill não existem neste repositório; o plano foi elaborado com base no `auth-login.md`, nos arquivos `.probe` existentes em `tests/` e no `probe.yaml`.

---

## 2. Fluxo de execução (conforme skill)

Para cada arquivo de casos de teste (aqui, apenas `auth-login.md`):

1. **Inicializar o APK** — instalar/inicializar o app no `emulator-5554` com o `ProbeAgent` habilitado (`PROBE_AGENT=true`).
2. **Validar pré-condições globais (Contexto)** — app instalado e aberto; `users.json` com usuários; dispositivo em pt-BR.
3. **Executar os cenários um por vez** — para cada cenário, validar cada passo **Então**, evidenciando com **screenshot** a cada validação.
4. Ao terminar os cenários do arquivo, **finalizar a sessão** (fechar o app).

---

## 3. Cenários a executar (mapeamento `auth-login.md` → `.probe`)

O arquivo `auth-login.md` define 19 cenários. Eles são cobertos pelos testes existentes em `tests/auth-login.probe` (TC01–TC19), que usam a receita `fazer login como` (`tests/recipes/login.probe`).

| # | Cenário (auth-login.md) | Teste `.probe` | Usuário / senha | Resultado esperado |
|---|-------------------------|----------------|-----------------|--------------------|
| 1 | Login bem-sucedido credenciais válidas | TC01 | dev / 123456 | Navega para Home; "Bem-vindo, Desenvolvedor!"; botão "Ler código de barras" |
| 2 | Login falha usuário inexistente | TC02 | usuario_inexistente / qualquer_senha | Erro "Credenciais inválidas" vermelho; permanece no login |
| 3 | Login falha senha incorreta | TC03 | dev / senha_errada | Erro "Credenciais inválidas"; permanece no login |
| 4 | Campo usuário vazio | TC04 | (vazio) / 123456 | Erro "Campo obrigatório"; foco no usuário |
| 5 | Campo senha vazio | TC05 | dev / (vazio) | Erro "Campo obrigatório"; foco na senha |
| 6 | Ambos campos vazios | TC06 | (vazio) / (vazio) | Erro "Campos obrigatórios"; permanece no login |
| 7 | Saudação na Home após login | TC07 | dev / 123456 | "Bem-vindo, Desenvolvedor!"; `#home_barcode_button` |
| 8 | Link "Esqueci minha senha" | TC08 | — | Link visível; toque não navega; permanece no login |
| 9 | Paleta de cores azul/branco | TC09 | — | Screenshot para validação visual |
| 10 | Botões com bordas arredondadas | TC10 | — | Screenshot para validação visual |
| 11 | Mensagem de erro em vermelho | TC11 | usuario_inexistente / qualquer_senha | Erro vermelho (Material 3) |
| 12 | Case-sensitivity (JOAO) | TC12 | DEV / 123456 | Erro "Credenciais inválidas" (case-sensitive) |
| 13 | Botão "Ler código de barras" não navega | TC13 | dev / 123456 | Permanece na Home após toque |
| 14 | Elementos obrigatórios login | TC14 | — | Usuário, Senha, Log In, "Esqueci minha senha" visíveis |
| 15 | Caracteres especiais | TC15 | joão@silva / s3nh@#$% | Processa entrada; erro ou sucesso conforme banco |
| 16 | Navegação de retorno (back) | TC16 | dev / 123456 | Back fecha/minimiza app; reabre em login |
| 17 | Máscara de senha | TC17 | — | Caracteres mascarados (•) |
| 18 | Tipo de teclado virtual | TC18 | — | Teclado alfanumérico nos campos |
| 19 | Performance login < 2s | TC19 | dev / 123456 | Navegação para Home em < 2s |

---

## 4. Evidências

- Screenshot a cada passo **Então** de cada cenário (via `take_screenshot` / `studio_screenshot`).
- Relatórios e screenshots gravados em `reports/` (configurado em `probe.yaml`).
- Relatório final: `.sdd/skills/e2e/mobile-android-test-executor/output/auth-login/test-report/test-report001-auth-login.md`.

---

## 5. Critério de sucesso

Um cenário é considerado **aprovado** quando todas as validações **Então** são encontradas na tela (texto ou widget) dentro do `timeout` de 30s por passo. Caso contrário, marcado como **falhado** com screenshot da falha.
