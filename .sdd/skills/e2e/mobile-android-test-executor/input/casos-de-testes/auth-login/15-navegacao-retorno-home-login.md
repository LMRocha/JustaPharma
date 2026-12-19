# Funcionalidade: Autenticação de Usuário e Tela Inicial

> **Como** usuário do aplicativo JustaPharma  
> **Eu quero** informar minhas credenciais na tela de login e ser redirecionado para a tela inicial  
> **Para que** eu possa acessar as funcionalidades principais do aplicativo

## Contexto (Pré-condições globais)
* **Dado** que o aplicativo JustaPharma está instalado e aberto no dispositivo Android
* **E** que o banco de dados local (`assets/users.json`) contém pelo menos um usuário válido com estrutura `{ "usuario": "string", "senha": "string", "primeiro_nome": "string" }`
* **E** que o dispositivo possui conexão com a internet (não necessária para validação local, mas garantida para execução)

---

## Cenário 15: Navegação de retorno da tela Home para tela de Login (se aplicável)
**Tags:** `@negativo` `@funcional` `@navegacao` `@fora-escopo`

* **Dado** que o usuário realizou login com sucesso e está na tela Home
* **Quando** o usuário pressiona o botão "Voltar" do sistema Android (back button ou gesto)
* **Então** o comportamento deve seguir o fluxo padrão do Android (fechar app ou voltar para tela anterior)
* **E** não deve haver botão de "Logout" na tela Home (fora de escopo desta spec)