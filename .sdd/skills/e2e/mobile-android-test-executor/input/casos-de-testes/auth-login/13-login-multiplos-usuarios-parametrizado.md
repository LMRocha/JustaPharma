# Funcionalidade: Autenticação de Usuário e Tela Inicial

> **Como** usuário do aplicativo JustaPharma  
> **Eu quero** informar minhas credenciais na tela de login e ser redirecionado para a tela inicial  
> **Para que** eu possa acessar as funcionalidades principais do aplicativo

## Contexto (Pré-condições globais)
* **Dado** que o aplicativo JustaPharma está instalado e aberto no dispositivo Android
* **E** que o banco de dados local (`assets/users.json`) contém pelo menos um usuário válido com estrutura `{ "usuario": "string", "senha": "string", "primeiro_nome": "string" }`
* **E** que o dispositivo possui conexão com a internet (não necessária para validação local, mas garantida para execução)

---

## Cenário 13: Login com múltiplos usuários válidos do banco local (parametrizado)
**Tags:** `@positivo` `@dados` `@regressao` `@funcional`

* **Dado** que o usuário possui o perfil `<perfil_usuario>`
* **Quando** ele informa `<usuario>` no campo "Usuário"
* **E** ele informa `<senha>` no campo "Senha"
* **E** ele toca no botão "Log In"
* **Então** o sistema deve navegar para a tela Home
* **E** a tela Home deve exibir a saudação "Bem-vindo, `<primeiro_nome_esperado>`"

### Exemplos

| perfil_usuario | usuario | senha | primeiro_nome_esperado |
| :--- | :--- | :--- | :--- |
| usuario_padrao_1 | joao.silva | senha123 | João |
| usuario_padrao_2 | maria.santos | senhaCorreta | Maria |
| usuario_padrao_3 | carlos.oliveira | minhaSenha456 | Carlos |
| usuario_com_nome_composto | ana.paula.souza | senhaAna | Ana |