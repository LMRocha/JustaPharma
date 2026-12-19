# Funcionalidade: Autenticação de Usuário e Tela Inicial

> **Como** usuário do aplicativo JustaPharma  
> **Eu quero** informar minhas credenciais na tela de login e ser redirecionado para a tela inicial  
> **Para que** eu possa acessar as funcionalidades principais do aplicativo

## Contexto (Pré-condições globais)
* **Dado** que o aplicativo JustaPharma está instalado e aberto no dispositivo Android
* **E** que o banco de dados local (`assets/users.json`) contém pelo menos um usuário válido com estrutura `{ "usuario": "string", "senha": "string", "primeiro_nome": "string" }`
* **E** que o dispositivo possui conexão com a internet (não necessária para validação local, mas garantida para execução)

---

## Cenário 9: Validação visual da identidade visual na tela de login
**Tags:** `@positivo` `@ui` `@visual` `@regressao` `@acessibilidade`

* **Dado** que o usuário está na tela de login
* **Quando** a tela é renderizada completamente
* **Então** todos os componentes visuais devem utilizar paleta de cores azul e branco com tons suaves
* **E** o botão "Log In" deve ter bordas arredondadas (sem cantos pontiagudos)
* **E** o botão "Log In" deve ter aparência suave (elevação/sombra sutil ou estilo flat com cantos arredondados)
* **E** os campos de entrada devem ter estilo consistente com a identidade visual (bordas arredondadas, cores da paleta)
* **E** o link "Esqueci minha senha" deve ter cor consistente com a paleta azul