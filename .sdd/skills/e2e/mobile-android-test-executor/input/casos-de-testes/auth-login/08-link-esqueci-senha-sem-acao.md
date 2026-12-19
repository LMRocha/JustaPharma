# Funcionalidade: Autenticação de Usuário e Tela Inicial

> **Como** usuário do aplicativo JustaPharma  
> **Eu quero** informar minhas credenciais na tela de login e ser redirecionado para a tela inicial  
> **Para que** eu possa acessar as funcionalidades principais do aplicativo

## Contexto (Pré-condições globais)
* **Dado** que o aplicativo JustaPharma está instalado e aberto no dispositivo Android
* **E** que o banco de dados local (`assets/users.json`) contém pelo menos um usuário válido com estrutura `{ "usuario": "string", "senha": "string", "primeiro_nome": "string" }`
* **E** que o dispositivo possui conexão com a internet (não necessária para validação local, mas garantida para execução)

---

## Cenário 8: Interação com link "Esqueci minha senha" sem funcionalidade implementada
**Tags:** `@negativo` `@regressao` `@funcional` `@fora-escopo` `@ui`

* **Dado** que o usuário está na tela de login
* **Quando** o usuário toca no link "Esqueci minha senha"
* **Então** o sistema não deve executar nenhuma ação de navegação
* **E** o sistema não deve exibir mensagens de erro ou sucesso
* **E** o sistema deve permanecer na tela de login
* **E** opcionalmente, pode registrar log de debug indicando que a funcionalidade não está implementada