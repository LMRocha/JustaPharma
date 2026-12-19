# Funcionalidade: Autenticação de Usuário e Tela Inicial

> **Como** usuário do aplicativo JustaPharma  
> **Eu quero** informar minhas credenciais na tela de login e ser redirecionado para a tela inicial  
> **Para que** eu possa acessar as funcionalidades principais do aplicativo

## Contexto (Pré-condições globais)
* **Dado** que o aplicativo JustaPharma está instalado e aberto no dispositivo Android
* **E** que o banco de dados local (`assets/users.json`) contém pelo menos um usuário válido com estrutura `{ "usuario": "string", "senha": "string", "primeiro_nome": "string" }`
* **E** que o dispositivo possui conexão com a internet (não necessária para validação local, mas garantida para execução)

---

## Cenário 14: Tentativa de login com credenciais inválidas variadas (parametrizado)
**Tags:** `@negativo` `@dados` `@regressao` `@funcional` `@seguranca`

* **Dado** que o usuário está na tela de login
* **Quando** ele informa `<usuario>` no campo "Usuário"
* **E** ele informa `<senha>` no campo "Senha"
* **E** ele toca no botão "Log In"
* **Então** o sistema deve exibir mensagem de erro em vermelho
* **E** o sistema deve permanecer na tela de login
* **E** a mensagem deve indicar `<resultado_esperado>`

### Exemplos

| usuario | senha | resultado_esperado |
| :--- | :--- | :--- |
| usuario.inexistente | qualquersenha | Credenciais inválidas |
| joao.silva | senhaErrada | Credenciais inválidas |
| maria.santos |  | Senha é obrigatória |
|  | senha123 | Usuário é obrigatório |
|  |  | Usuário e senha são obrigatórios |
| JOAO.SILVA | senha123 | Credenciais inválidas (case sensitive) |
| joao.silva | SENHA123 | Credenciais inválidas (case sensitive) |