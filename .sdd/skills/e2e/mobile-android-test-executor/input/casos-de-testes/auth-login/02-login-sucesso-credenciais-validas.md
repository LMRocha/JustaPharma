# Funcionalidade: Autenticação de Usuário e Tela Inicial

> **Como** usuário do aplicativo JustaPharma  
> **Eu quero** informar minhas credenciais na tela de login e ser redirecionado para a tela inicial  
> **Para que** eu possa acessar as funcionalidades principais do aplicativo

## Contexto (Pré-condições globais)
* **Dado** que o aplicativo JustaPharma está instalado e aberto no dispositivo Android
* **E** que o banco de dados local (`assets/users.json`) contém pelo menos um usuário válido com estrutura `{ "usuario": "string", "senha": "string", "primeiro_nome": "string" }`
* **E** que o dispositivo possui conexão com a internet (não necessária para validação local, mas garantida para execução)

---

## Cenário 2: Login bem-sucedido com credenciais válidas cadastradas no banco local
**Tags:** `@positivo` `@regressao` `@funcional` `@smoke` `@critico`

* **Dado** que o usuário está na tela de login
* **E** que o banco local contém um usuário com `usuario: "joao.silva"`, `senha: "senha123"`, `primeiro_nome: "João"`
* **Quando** o usuário informa "joao.silva" no campo "Usuário"
* **E** o usuário informa "senha123" no campo "Senha"
* **E** o usuário toca no botão "Log In"
* **Então** o sistema deve validar as credenciais contra o banco local (`assets/users.json`)
* **E** o sistema deve navegar para a tela Home
* **E** a tela Home deve exibir a saudação "Bem-vindo, João" utilizando o campo `primeiro_nome` do usuário autenticado
* **E** a tela Home deve exibir um único botão de ação com rótulo "Ler código de barras"
* **E** o botão "Ler código de barras" deve conter uma imagem/ícone representativo de código de barras
* **E** ao tocar no botão "Ler código de barras", nenhuma navegação deve ocorrer (funcionalidade futura)