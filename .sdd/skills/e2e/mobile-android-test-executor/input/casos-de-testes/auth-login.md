# Funcionalidade: Autenticação de Usuário e Tela Inicial

> **Como** usuário do aplicativo JustaPharma  
> **Eu quero** informar minhas credenciais na tela de login e ser redirecionado para a tela inicial  
> **Para que** eu possa acessar as funcionalidades principais do aplicativo

## Contexto (Pré-condições globais)
* **Dado** que o aplicativo JustaPharma está instalado e aberto no dispositivo Android
* **E** o banco de dados local `assets/users.json` contém usuários válidos para teste (ex.: `usuario: "joao", senha: "123456", primeiro_nome: "João"`)
* **E** o dispositivo está em português (pt-BR)

---

## Cenário 1: Login bem-sucedido com credenciais válidas
**Tags:** `@positivo` `@regressao` `@smoke` `@critico`

* **Dado** que o usuário está na tela de login
* **E** os campos de usuário e senha estão visíveis e habilitados
* **Quando** o usuário informa "joao" no campo "Usuário"
* **E** o usuário informa "123456" no campo "Senha"
* **E** o usuário toca no botão "Log In"
* **Então** o sistema deve validar as credenciais contra o banco local
* **E** o sistema deve navegar para a tela Home
* **E** a tela Home deve exibir a saudação "Bem-vindo, João"
* **E** a tela Home deve exibir o botão "Ler código de barras" com ícone representativo

---

## Cenário 2: Login falha com usuário inexistente
**Tags:** `@negativo` `@regressao` `@funcional`

* **Dado** que o usuário está na tela de login
* **Quando** o usuario informa "usuario_inexistente" no campo "Usuário"
* **E** o usuário informa "qualquer_senha" no campo "Senha"
* **E** o usuário toca no botão "Log In"
* **Então** o sistema deve exibir mensagem de erro em vermelho informando credenciais inválidas
* **E** o sistema deve permanecer na tela de login
* **E** os campos de usuário e senha devem permanecer preenchidos

---

## Cenário 3: Login falha com senha incorreta para usuário existente
**Tags:** `@negativo` `@regressao` `@funcional`

* **Dado** que o usuário está na tela de login
* **Quando** o usuário informa "joao" no campo "Usuário"
* **E** o usuário informa "senha_errada" no campo "Senha"
* **E** o usuário toca no botão "Log In"
* **Então** o sistema deve exibir mensagem de erro em vermelho informando credenciais inválidas
* **E** o sistema deve permanecer na tela de login

---

## Cenário 4: Login falha com campo usuário vazio
**Tags:** `@negativo` `@regressao` `@validacao` `@campo_obrigatorio`

* **Dado** que o usuário está na tela de login
* **Quando** o usuário deixa o campo "Usuário" vazio
* **E** o usuário informa "123456" no campo "Senha"
* **E** o usuário toca no botão "Log In"
* **Então** o sistema deve exibir mensagem de erro em vermelho informando campo obrigatório
* **E** o sistema deve permanecer na tela de login
* **E** o foco deve permanecer no campo "Usuário"

---

## Cenário 5: Login falha com campo senha vazio
**Tags:** `@negativo` `@regressao` `@validacao` `@campo_obrigatorio`

* **Dado** que o usuário está na tela de login
* **Quando** o usuário informa "joao" no campo "Usuário"
* **E** o usuário deixa o campo "Senha" vazio
* **E** o usuário toca no botão "Log In"
* **Então** o sistema deve exibir mensagem de erro em vermelho informando campo obrigatório
* **E** o sistema deve permanecer na tela de login
* **E** o foco deve permanecer no campo "Senha"

---

## Cenário 6: Login falha com ambos os campos vazios
**Tags:** `@negativo` `@regressao` `@validacao` `@campo_obrigatorio`

* **Dado** que o usuário está na tela de login
* **Quando** o usuário deixa o campo "Usuário" vazio
* **E** o usuário deixa o campo "Senha" vazio
* **E** o usuário toca no botão "Log In"
* **Então** o sistema deve exibir mensagem de erro em vermelho informando campos obrigatórios
* **E** o sistema deve permanecer na tela de login

---

## Cenário 7: Visualização da tela Home após login bem-sucedido
**Tags:** `@positivo` `@regressao` `@ui` `@home`

* **Dado** que o usuário realizou login com credenciais válidas ("joao" / "123456")
* **Quando** a tela Home é renderizada
* **Então** a tela deve exibir saudação "Bem-vindo, João" (usando campo `primeiro_nome` do JSON)
* **E** a tela deve exibir exatamente um botão de ação com rótulo "Ler código de barras"
* **E** o botão deve conter imagem/ícone representativo de código de barras
* **E** o botão não deve realizar navegação ao ser tocado (funcionalidade futura)

---

## Cenário 8: Link "Esqueci minha senha" presente na tela de login
**Tags:** `@positivo` `@regressao` `@ui` `@fora_escopo`

* **Dado** que o usuário está na tela de login
* **Quando** o usuário visualiza a tela de login
* **Então** o link "Esqueci minha senha" deve estar visível
* **E** ao tocar no link "Esqueci minha senha", nenhuma ação deve ser executada
* **E** o usuário deve permanecer na tela de login

---

## Cenário 9: Validação da identidade visual - Paleta de cores azul/branco
**Tags:** `@positivo` `@regressao` `@ui` `@visual` `@acessibilidade`

* **Dado** que o usuário está na tela de login ou na tela Home
* **Quando** as telas são renderizadas
* **Então** todos os componentes visuais devem utilizar paleta de cores azul e branco com tons suaves
* **E** o fundo deve ser predominantemente branco ou azul claro suave
* **E** textos principais devem ser em azul escuro ou branco (conforme contraste)
* **E** elementos de destaque (botões primários) devem usar tom de azul da identidade visual

---

## Cenário 10: Validação da identidade visual - Botões com bordas arredondadas
**Tags:** `@positivo` `@regressao` `@ui` `@visual`

* **Dado** que o usuário está na tela de login ou na tela Home
* **Quando** os botões são renderizados (botão "Log In", botão "Ler código de barras")
* **Então** todos os botões devem ter bordas arredondadas (border radius > 0)
* **E** os botões não devem apresentar cantos pontiagudos (90 graus)
* **E** os botões devem ter aparência suave (elevação/sombra sutil ou estilo Material 3 filled/tonal)

---

## Cenário 11: Validação de mensagem de erro em vermelho
**Tags:** `@negativo` `@regressao` `@ui` `@visual` `@validacao`

* **Dado** que ocorre um erro de validação (credenciais inválidas ou campos vazios)
* **Quando** a mensagem de erro é exibida na tela de login
* **Então** a mensagem de erro deve ser renderizada na cor vermelha (vermelho de erro Material 3 / #BA1A1A ou equivalente)
* **E** a mensagem deve ser legível e posicionada próxima aos campos ou em área de destaque

---

## Cenário 12: Login com diferentes usuários do banco local
**Tags:** `@positivo` `@dados` `@regressao`

* **Dado** que o banco local contém múltiplos usuários cadastrados
* **Quando** o usuário informa credenciais válidas de qualquer usuário cadastrado
* **Então** o sistema deve autenticar e exibir saudação com o `primeiro_nome` correspondente ao usuário logado

### Exemplos

| usuario | senha | primeiro_nome_esperado | saudacao_esperada |
| :--- | :--- | :--- | :--- |
| joao | 123456 | João | Bem-vindo, João |
| maria | abc123 | Maria | Bem-vindo, Maria |
| carlos | senha123 | Carlos | Bem-vindo, Carlos |
| ana | ana2024 | Ana | Bem-vindo, Ana |

---

## Cenário 13: Comportamento do botão "Ler código de barras" na Home
**Tags:** `@positivo` `@regressao` `@ui` `@fora_escopo` `@futuro`

* **Dado** que o usuário está na tela Home após login bem-sucedido
* **Quando** o usuário toca no botão "Ler código de barras"
* **Então** nenhuma navegação deve ocorrer
* **E** nenhuma ação funcional deve ser executada (apenas log de debug opcional)
* **E** o usuário deve permanecer na tela Home

---

## Cenário 14: Tela de login - Elementos obrigatórios presentes
**Tags:** `@positivo` `@regressao` `@ui` `@smoke`

* **Dado** que o usuário abre o aplicativo
* **Quando** a tela de login é renderizada
* **Então** deve ser exibido campo de entrada "Usuário"
* **E** deve ser exibido campo de entrada "Senha" (com mascara de senha)
* **E** deve ser exibido botão "Log In"
* **E** deve ser exibido link "Esqueci minha senha"
* **E** todos os elementos devem estar dispostos verticalmente de forma legível

---

## Cenário 15: Tentativa de login com caracteres especiais nos campos
**Tags:** `@negativo` `@regressao` `@validacao` `@borda`

* **Dado** que o usuário está na tela de login
* **Quando** o usuário informa "joão@silva" no campo "Usuário"
* **E** o usuário informa "s3nh@#$%" no campo "Senha"
* **E** o usuário toca no botão "Log In"
* **Então** o sistema deve processar a entrada normalmente
* **E** se as credenciais não existirem no banco local, deve exibir erro de credenciais inválidas em vermelho
* **E** se as credenciais existirem, deve realizar login e navegar para Home

---

## Cenário 16: Navegação de retorno da Home para Login (se aplicável)
**Tags:** `@negativo` `@regressao` `@navegacao` `@futuro`

* **Dado** que o usuário está na tela Home após login bem-sucedido
* **Quando** o usuário pressiona o botão "Voltar" do sistema Android (gestura ou botão)
* **Então** o aplicativo deve fechar ou minimizar (não deve voltar para tela de login, pois não há logout implementado)
* **E** ao reabrir o app, deve exibir a tela de login novamente (sem persistência de sessão)

---

## Cenário 17: Validação de máscara de senha no campo Senha
**Tags:** `@positivo` `@regressao` `@ui` `@seguranca_basica`

* **Dado** que o usuário está na tela de login
* **Quando** o usuário digita caracteres no campo "Senha"
* **Então** os caracteres devem ser mascarados (exibidos como • ou ●)
* **E** o texto real não deve ser visível durante a digitação

---

## Cenário 18: Teclado virtual - Tipo de entrada apropriado
**Tags:** `@positivo` `@regressao` `@ui` `@usabilidade`

* **Dado** que o usuário está na tela de login
* **Quando** o usuário foca no campo "Usuário"
* **Então** o teclado virtual deve exibir layout alfanumérico padrão
* **Quando** o usuário foca no campo "Senha"
* **Então** o teclado virtual deve exibir layout alfanumérico com sugestão de senha (se suportado pelo OS)

---

## Cenário 19: Login com usuário cadastrado em maiúsculas/minúsculas (case sensitivity)
**Tags:** `@negativo` `@regressao` `@funcional` `@borda`

* **Dado** que o banco local contém usuário "joao" (minúsculo)
* **Quando** o usuário informa "JOAO" no campo "Usuário"
* **E** o usuário informa "123456" no campo "Senha"
* **E** o usuário toca no botão "Log In"
* **Então** o sistema deve exibir erro de credenciais inválidas (validação case-sensitive)
* **E** o sistema deve permanecer na tela de login

---

## Cenário 20: Performance - Tempo de resposta do login
**Tags:** `@positivo` `@performance` `@nao_funcional`

* **Dado** que o usuário está na tela de login
* **Quando** o usuário informa credenciais válidas e toca em "Log In"
* **Então** a navegação para a tela Home deve ocorrer em menos de 2 segundos
* **E** não deve haver travamento visível da interface durante a validação