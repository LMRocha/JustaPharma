# Funcionalidade: Autenticação de Usuário e Tela Inicial

> **Como** usuário do aplicativo JustaPharma  
> **Eu quero** informar minhas credenciais na tela de login e ser redirecionado para a tela inicial  
> **Para que** eu possa acessar as funcionalidades principais do aplicativo

## Contexto (Pré-condições globais)
* **Dado** que o aplicativo JustaPharma está instalado e aberto no dispositivo Android
* **E** que o banco de dados local (`assets/users.json`) contém pelo menos um usuário válido com estrutura `{ "usuario": "string", "senha": "string", "primeiro_nome": "string" }`
* **E** que o dispositivo possui conexão com a internet (não necessária para validação local, mas garantida para execução)

---

## Cenário 16: Persistência da sessão não implementada (validação de fora de escopo)
**Tags:** `@negativo` `@funcional` `@fora-escopo` `@seguranca`

* **Dado** que o usuário realizou login com sucesso e está na tela Home
* **Quando** o usuário fecha completamente o aplicativo (remove da recentes)
* **E** o usuário reabre o aplicativo
* **Então** o sistema deve exibir a tela de login novamente (sessão não persistida - fora de escopo)
* **E** o usuário deve realizar login novamente para acessar a Home