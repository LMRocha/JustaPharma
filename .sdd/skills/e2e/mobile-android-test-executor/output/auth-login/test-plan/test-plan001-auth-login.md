# Plano de Execução de Testes E2E - Autenticação de Usuário (auth-login)

## Informações Gerais
- **Feature:** Autenticação de Usuário e Tela Inicial
- **Slug:** auth-login
- **Dispositivo:** medium_phone (emulator-5554)
- **App:** JustaPharma (com.justapharma.justapharma)
- **Data de Criação:** 2024-12-18
- **Total de Casos de Teste:** 18

---

## Pré-Condições Globais (Contexto Comum a Todos os CTs)
1. Aplicativo JustaPharma instalado e aberto no dispositivo Android (emulator-5554)
2. Banco de dados local (`assets/users.json`) contém usuários válidos com estrutura `{ "usuario": "string", "senha": "string", "primeiro_nome": "string" }`
3. Dispositivo possui conexão com a internet
4. **Nota Importante:** O arquivo `assets/users.json` atual contém usuários `dev`/`123456` e `teste`/`teste`. Os casos de teste referenciam usuários como `joao.silva`, `maria.santos`, etc. **Será necessário ajustar os dados de teste ou o arquivo users.json para compatibilidade.**

---

## Estratégia de Execução
- **Ordem:** Sequencial (um CT por vez)
- **Fluxo por CT:**
  1. Inicializar app (cold start no primeiro CT, restart nos subsequentes)
  2. Executar Contexto (Pré-condições globais)
  3. Executar Cenários do CT (validando cada passo "Então" com screenshot)
  4. Fechar app
  5. Próximo CT

---

## Mapeamento de Casos de Teste para Execução

| # | Arquivo | CT ID | Cenários | Tags | Prioridade | Observações |
|---|---------|-------|----------|------|------------|-------------|
| 1 | 01-exibicao-tela-login.md | CT001 | 1 | @positivo @regressao @ui @smoke | Alta | Validação UI inicial |
| 2 | 02-login-sucesso-credenciais-validas.md | CT002 | 1 | @positivo @regressao @funcional @smoke @critico | Crítica | Requer usuário válido no users.json |
| 3 | 03-login-usuario-inexistente.md | CT003 | 1 | @negativo @regressao @funcional @seguranca | Alta | |
| 4 | 04-login-senha-incorreta.md | CT004 | 1 | @negativo @regressao @funcional @seguranca | Alta | |
| 5 | 05-login-campo-usuario-vazio.md | CT005 | 1 | @negativo @regressao @funcional @validacao @borda | Média | |
| 6 | 06-login-campo-senha-vazio.md | CT006 | 1 | @negativo @regressao @funcional @validacao @borda | Média | |
| 7 | 07-login-ampos-campos-vazios.md | CT007 | 1 | @negativo @regressao @funcional @validacao @borda | Média | |
| 8 | 08-link-esqueci-senha-sem-acao.md | CT008 | 1 | @negativo @regressao @funcional @fora-escopo @ui | Baixa | Fora de escopo |
| 9 | 09-visual-identidade-login.md | CT009 | 1 | @positivo @ui @visual @regressao @acessibilidade | Média | Validação visual |
| 10 | 10-visual-identidade-home.md | CT010 | 1 | @positivo @ui @visual @regressao @acessibilidade | Média | Requer login prévio |
| 11 | 11-erro-vermelho-credenciais-invalidas.md | CT011 | 1 | @negativo @ui @visual @regressao @funcional | Alta | |
| 12 | 12-erro-vermelho-campos-vazios.md | CT012 | 1 | @negativo @ui @visual @regressao @validacao | Média | |
| 13 | 13-login-multiplos-usuarios-parametrizado.md | CT013 | 4 (parametrizado) | @positivo @dados @regressao @funcional | Alta | 4 variações de dados |
| 14 | 14-login-credenciais-invalidas-parametrizado.md | CT014 | 7 (parametrizado) | @negativo @dados @regressao @funcional @seguranca | Alta | 7 variações de dados |
| 15 | 15-navegacao-retorno-home-login.md | CT015 | 1 | @negativo @funcional @navegacao @fora-escopo | Baixa | Fora de escopo |
| 16 | 16-sessao-nao-persistida.md | CT016 | 1 | @negativo @funcional @fora-escopo @seguranca | Baixa | Fora de escopo |
| 17 | 17-campo-senha-mascaramento.md | CT017 | 1 | @positivo @ui @seguranca @regressao | Média | |
| 18 | 18-teclado-virtual-campos-login.md | CT018 | 1 | @positivo @ui @usabilidade @regressao | Média | |

---

## Plano de Execução Detalhado por CT

### CT001 - Exibição inicial da tela de login
**Arquivo:** `01-exibicao-tela-login.md`
**Cenário 1:** Exibição inicial da tela de login com todos os elementos obrigatórios

**Passos de Execução:**
1. Inicializar app JustaPharma
2. Aguardar renderização da tela de login
3. **Validar (Então + Screenshot):**
   - Campo "Usuário" exibido
   - Campo "Senha" exibido com mascaramento
   - Botão "Log In" com bordas arredondadas, paleta azul/branco
   - Link "Esqueci minha senha" posicionado abaixo do botão
   - Paleta de cores azul/branco em todos os componentes
   - Botão "Log In" com aparência suave (bordas arredondadas)

---

### CT002 - Login bem-sucedido com credenciais válidas
**Arquivo:** `02-login-sucesso-credenciais-validas.md`
**Cenário 2:** Login bem-sucedido com credenciais válidas cadastradas no banco local

**Dados de Teste Necessários:** Usuário `dev` / senha `123456` (conforme users.json atual)
**Nota:** Ajustar expected primeiro_nome para "Desenvolvedor"

**Passos de Execução:**
1. Inicializar app / Reiniciar app
2. Estar na tela de login
3. Informar "dev" no campo "Usuário"
4. Informar "123456" no campo "Senha"
5. Tocar no botão "Log In"
6. **Validar (Então + Screenshot):**
   - Navegação para tela Home
   - Saudação "Bem-vindo, Desenvolvedor" exibida
   - Botão "Ler código de barras" exibido
   - Ícone de código de barras no botão
   - Toque no botão não navega (funcionalidade futura)

---

### CT003 - Tentativa de login com usuário inexistente
**Arquivo:** `03-login-usuario-inexistente.md`
**Cenário 3:** Tentativa de login com usuário inexistente no banco local

**Passos de Execução:**
1. Reiniciar app
2. Estar na tela de login
3. Informar "usuario.inexistente" no campo "Usuário"
4. Informar "qualquersenha" no campo "Senha"
5. Tocar no botão "Log In"
6. **Validar (Então + Screenshot):**
   - Mensagem de erro vermelha "Credenciais inválidas" (ou similar)
   - Permanece na tela de login
   - Campos permanecem preenchidos

---

### CT004 - Tentativa de login com senha incorreta
**Arquivo:** `04-login-senha-incorreta.md`
**Cenário 4:** Tentativa de login com senha incorreta para usuário existente

**Dados:** Usuário `teste` / senha incorreta `senhaErrada`

**Passos de Execução:**
1. Reiniciar app
2. Estar na tela de login
3. Informar "teste" no campo "Usuário"
4. Informar "senhaErrada" no campo "Senha"
5. Tocar no botão "Log In"
6. **Validar (Então + Screenshot):**
   - Mensagem de erro vermelha
   - Permanece na tela de login

---

### CT005 - Campo Usuário vazio
**Arquivo:** `05-login-campo-usuario-vazio.md`
**Cenário 5:** Tentativa de login com campo Usuário vazio

**Passos de Execução:**
1. Reiniciar app
2. Estar na tela de login
3. Deixar campo "Usuário" vazio
4. Informar "123456" no campo "Senha"
5. Tocar no botão "Log In"
6. **Validar (Então + Screenshot):**
   - Mensagem de erro vermelha "Usuário é obrigatório"
   - Permanece na tela de login
   - Campo "Senha" mantém valor

---

### CT006 - Campo Senha vazio
**Arquivo:** `06-login-campo-senha-vazio.md`
**Cenário 6:** Tentativa de login com campo Senha vazio

**Passos de Execução:**
1. Reiniciar app
2. Estar na tela de login
3. Informar "dev" no campo "Usuário"
3. Deixar campo "Senha" vazio
4. Tocar no botão "Log In"
5. **Validar (Então + Screenshot):**
   - Mensagem de erro vermelha "Senha é obrigatória"
   - Permanece na tela de login
   - Campo "Usuário" mantém valor

---

### CT007 - Ambos campos vazios
**Arquivo:** `07-login-ampos-campos-vazios.md`
**Cenário 7:** Tentativa de login com ambos os campos vazios

**Passos de Execução:**
1. Reiniciar app
2. Estar na tela de login
3. Deixar campo "Usuário" vazio
4. Deixar campo "Senha" vazio
5. Tocar no botão "Log In"
6. **Validar (Então + Screenshot):**
   - Mensagem de erro vermelha indicando ambos obrigatórios
   - Permanece na tela de login

---

### CT008 - Link "Esqueci minha senha" sem ação
**Arquivo:** `08-link-esqueci-senha-sem-acao.md`
**Cenário 8:** Interação com link "Esqueci minha senha" sem funcionalidade implementada

**Passos de Execução:**
1. Reiniciar app
2. Estar na tela de login
3. Tocar no link "Esqueci minha senha"
4. **Validar (Então + Screenshot):**
   - Nenhuma navegação ocorre
   - Nenhuma mensagem de erro/sucesso
   - Permanece na tela de login
   - (Opcional) Log de debug registrado

---

### CT009 - Validação visual identidade na tela de login
**Arquivo:** `09-visual-identidade-login.md`
**Cenário 9:** Validação visual da identidade visual na tela de login

**Passos de Execução:**
1. Reiniciar app
2. Aguardar renderização completa da tela de login
3. **Validar (Então + Screenshot):**
   - Paleta azul/branco tons suaves em todos componentes
   - Botão "Log In" com bordas arredondadas
   - Botão "Log In" com aparência suave (elevação/sombra sutil ou flat)
   - Campos de entrada com estilo consistente (bordas arredondadas, cores da paleta)
   - Link "Esqueci minha senha" com cor da paleta azul

---

### CT010 - Validação visual identidade na tela Home
**Arquivo:** `10-visual-identidade-home.md`
**Cenário 10:** Validação visual da identidade visual na tela Home

**Pré-condição:** Login bem-sucedido prévio (CT002)

**Passos de Execução:**
1. Realizar login válido (reutilizar fluxo CT002)
2. Aguardar renderização completa da tela Home
3. **Validar (Então + Screenshot):**
   - Paleta azul/branco tons suaves em todos componentes
   - Botão "Ler código de barras" com bordas arredondadas
   - Botão "Ler código de barras" com aparência suave
   - Saudação "Bem-vindo, [primeiro_nome]" com tipografia legível e cor da paleta
   - Ícone de código de barras visível e identificado no botão

---

### CT011 - Mensagem de erro vermelha para credenciais inválidas
**Arquivo:** `11-erro-vermelho-credenciais-invalidas.md`
**Cenário 11:** Validação da mensagem de erro em vermelho para credenciais inválidas

**Passos de Execução:**
1. Reiniciar app
2. Estar na tela de login
3. Informar credenciais inválidas (ex: usuario.inexistente / qualquersenha)
4. Tocar no botão "Log In"
5. **Validar (Então + Screenshot):**
   - Mensagem de erro na cor vermelha (ex: #FF0000, #DC2626, ou vermelho Material Design)
   - Mensagem legível e posicionada visivelmente (próxima aos campos ou snackbar/toast)
   - Contraste adequado com fundo para acessibilidade

---

### CT012 - Mensagem de erro vermelha para campos vazios
**Arquivo:** `12-erro-vermelho-campos-vazios.md`
**Cenário 12:** Validação da mensagem de erro em vermelho para campos obrigatórios vazios

**Passos de Execução:**
1. Reiniciar app
2. Estar na tela de login
3. Deixar um ou ambos campos vazios
4. Tocar no botão "Log In"
5. **Validar (Então + Screenshot):**
   - Mensagem de erro na cor vermelha
   - Mensagem indica claramente qual(is) campo(s) não preenchido(s)
   - Contraste adequado para acessibilidade

---

### CT013 - Login com múltiplos usuários válidos (parametrizado)
**Arquivo:** `13-login-multiplos-usuarios-parametrizado.md`
**Cenário 13:** Login com múltiplos usuários válidos do banco local (parametrizado)

**Dados de Teste (ajustados para users.json atual):**

| Iteração | perfil_usuario | usuario | senha | primeiro_nome_esperado |
|----------|----------------|---------|-------|------------------------|
| 1 | usuario_padrao_1 | dev | 123456 | Desenvolvedor |
| 2 | usuario_padrao_2 | teste | teste | Teste |

**Passos de Execução (por iteração):**
1. Reiniciar app
2. Estar na tela de login
3. Informar `<usuario>` no campo "Usuário"
4. Informar `<senha>` no campo "Senha"
5. Tocar no botão "Log In"
6. **Validar (Então + Screenshot):**
   - Navegação para tela Home
   - Saudação "Bem-vindo, `<primeiro_nome_esperado>`" exibida

---

### CT014 - Tentativa de login com credenciais inválidas variadas (parametrizado)
**Arquivo:** `14-login-credenciais-invalidas-parametrizado.md`
**Cenário 14:** Tentativa de login com credenciais inválidas variadas (parametrizado)

**Dados de Teste:**

| Iteração | usuario | senha | resultado_esperado |
|----------|---------|-------|-------------------|
| 1 | usuario.inexistente | qualquersenha | Credenciais inválidas |
| 2 | dev | senhaErrada | Credenciais inválidas |
| 3 | teste | (vazio) | Senha é obrigatória |
| 4 | (vazio) | 123456 | Usuário é obrigatório |
| 5 | (vazio) | (vazio) | Usuário e senha são obrigatórios |
| 6 | DEV | 123456 | Credenciais inválidas (case sensitive) |
| 7 | dev | 1234567 | Credenciais inválidas (case sensitive) |

**Passos de Execução (por iteração):**
1. Reiniciar app
2. Estar na tela de login
3. Informar `<usuario>` no campo "Usuário"
4. Informar `<senha>` no campo "Senha"
5. Tocar no botão "Log In"
6. **Validar (Então + Screenshot):**
   - Mensagem de erro em vermelho
   - Permanece na tela de login
   - Mensagem indica `<resultado_esperado>`

---

### CT015 - Navegação de retorno Home → Login
**Arquivo:** `15-navegacao-retorno-home-login.md`
**Cenário 15:** Navegação de retorno da tela Home para tela de Login (se aplicável)

**Pré-condição:** Login bem-sucedido prévio

**Passos de Execução:**
1. Realizar login válido
2. Estar na tela Home
3. Pressionar botão "Voltar" do Android (back button ou gesto)
4. **Validar (Então + Screenshot):**
   - Comportamento padrão do Android (fechar app ou voltar)
   - Sem botão "Logout" na tela Home

---

### CT016 - Persistência de sessão não implementada
**Arquivo:** `16-sessao-nao-persistida.md`
**Cenário 16:** Persistência da sessão não implementada (validação de fora de escopo)

**Passos de Execução:**
1. Realizar login válido
2. Estar na tela Home
3. Fechar completamente o app (remover da recentes)
4. Reabrir o app
5. **Validar (Então + Screenshot):**
   - Tela de login exibida novamente
   - Usuário deve realizar login novamente

---

### CT017 - Campo senha com mascaramento
**Arquivo:** `17-campo-senha-mascaramento.md`
**Cenário 17:** Campo de senha com mascaramento de caracteres

**Passos de Execução:**
1. Reiniciar app
2. Estar na tela de login
3. Digitar caracteres no campo "Senha"
4. **Validar (Então + Screenshot):**
   - Cada caractere mascarado (• ou ●)
   - Texto real não visível durante digitação
   - (Opcional) Botão "Mostrar/Ocultar senha" funciona se implementado

---

### CT018 - Teclado virtual adequado
**Arquivo:** `18-teclado-virtual-campos-login.md`
**Cenário 18:** Teclado virtual adequado para campos de login

**Passos de Execução:**
1. Reiniciar app
2. Estar na tela de login
3. Tocar no campo "Usuário"
4. **Validar (Então + Screenshot):**
   - Teclado alfanumérico padrão exibido
5. Tocar no campo "Senha"
6. **Validar (Então + Screenshot):**
   - Teclado alfanumérico padrão exibido
   - Ação "Próximo"/"Enter" no campo Usuário move foco para Senha
   - Ação "Ir"/"Enter" no campo Senha aciona botão "Log In"

---

## Configuração do Ambiente de Execução

### Dispositivo
- **ID:** medium_phone
- **Serial:** emulator-5554
- **Status:** Running ✓

### App Build
```bash
cd D:/workspace/projetos/justapharma
flutter build apk --debug
```

### Patrol Test Execution
```bash
# Executar testes patrol (quando implementados)
patrol test --target integration_test/app_test.dart --device emulator-5554
```

### MCP Patrol
- Verificar conexão MCP Patrol antes de executar
- Usar ferramentas MCP para interação com dispositivo

---

## Critérios de Sucesso/Falha

| Critério | Sucesso | Falha |
|----------|---------|-------|
| Execução do CT | Todos os passos "Então" validados com screenshots | Qualquer validação "Então" falhar |
| Screenshot | Capturado para cada validação "Então" | Screenshot ausente ou corrompido |
| Tempo de execução | < 60s por CT (exceto CT013, CT014 parametrizados) | > 120s por CT |
| App crashes | Zero crashes durante execução | Qualquer crash do app |

---

## Riscos e Mitigações

| Risco | Impacto | Mitigação |
|-------|---------|-----------|
| users.json incompatível com CTs | CT002, CT013, CT014 falham | Ajustar dados de teste para usuários reais (dev/teste) |
| App não instalado | Todos CTs falham | Verificar build e install antes de iniciar |
| Emulator instável | Execução intermitente | Reiniciar emulator se necessário |
| Patrol MCP desconectado | Não consegue executar | Verificar `patrol doctor` e reconectar MCP |

---

## Entregáveis

1. **Test Plan:** Este arquivo (`test-plan001-auth-login.md`)
2. **Test Report:** `test-report001-auth-login.md` (gerado após execução)
3. **Screenshots:** Organizados por CT/Cenário/Passo na pasta de evidências
4. **Logs:** Logs de execução do Patrol/MCP

---

## Aprovação

- [ ] Plano revisado e aprovado
- [ ] Ambiente preparado (emulator, app build, patrol doctor OK)
- [ ] Dados de teste ajustados (users.json vs CTs)
- [ ] Execução autorizada