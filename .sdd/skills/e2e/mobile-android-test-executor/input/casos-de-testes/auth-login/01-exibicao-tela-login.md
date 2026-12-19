# Funcionalidade: Autenticação de Usuário e Tela Inicial

> **Como** usuário do aplicativo JustaPharma  
> **Eu quero** informar minhas credenciais na tela de login e ser redirecionado para a tela inicial  
> **Para que** eu possa acessar as funcionalidades principais do aplicativo

## Contexto (Pré-condições globais)
* **Dado** que o aplicativo JustaPharma está instalado e aberto no dispositivo Android
* **E** que o banco de dados local (`assets/users.json`) contém pelo menos um usuário válido com estrutura `{ "usuario": "string", "senha": "string", "primeiro_nome": "string" }`
* **E** que o dispositivo possui conexão com a internet (não necessária para validação local, mas garantida para execução)

---

## Cenário 1: Exibição inicial da tela de login com todos os elementos obrigatórios
**Tags:** `@positivo` `@regressao` `@ui` `@smoke`

* **Dado** que o usuário abre o aplicativo JustaPharma pela primeira vez
* **Quando** a tela de login é renderizada
* **Então** o sistema deve exibir o campo de entrada para "Usuário"
* **E** o sistema deve exibir o campo de entrada para "Senha" com mascaramento de caracteres
* **E** o sistema deve exibir o botão "Log In" com estilo de bordas arredondadas e paleta azul/branco
* **E** o sistema deve exibir o link "Esqueci minha senha" posicionado abaixo do botão de login
* **E** todos os componentes visuais devem utilizar paleta de cores azul e branco com tons suaves
* **E** o botão "Log In" deve ter aparência suave, sem bordas pontiagudas (bordas arredondadas)