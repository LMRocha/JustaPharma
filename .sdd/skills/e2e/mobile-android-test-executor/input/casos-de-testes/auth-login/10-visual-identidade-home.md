# Funcionalidade: Autenticação de Usuário e Tela Inicial

> **Como** usuário do aplicativo JustaPharma  
> **Eu quero** informar minhas credenciais na tela de login e ser redirecionado para a tela inicial  
> **Para que** eu possa acessar as funcionalidades principais do aplicativo

## Contexto (Pré-condições globais)
* **Dado** que o aplicativo JustaPharma está instalado e aberto no dispositivo Android
* **E** que o banco de dados local (`assets/users.json`) contém pelo menos um usuário válido com estrutura `{ "usuario": "string", "senha": "string", "primeiro_nome": "string" }`
* **E** que o dispositivo possui conexão com a internet (não necessária para validação local, mas garantida para execução)

---

## Cenário 10: Validação visual da identidade visual na tela Home
**Tags:** `@positivo` `@ui` `@visual` `@regressao` `@acessibilidade`

* **Dado** que o usuário realizou login com sucesso e está na tela Home
* **Quando** a tela Home é renderizada completamente
* **Então** todos os componentes visuais devem utilizar paleta de cores azul e branco com tons suaves
* **E** o botão "Ler código de barras" deve ter bordas arredondadas (sem cantos pontiagudos)
* **E** o botão "Ler código de barras" deve ter aparência suave
* **E** a saudação "Bem-vindo, [primeiro_nome]" deve ser exibida com tipografia legível e cor da paleta
* **E** o botão "Ler código de barras" deve conter imagem/ícone representativo de código de barras visível e identificado