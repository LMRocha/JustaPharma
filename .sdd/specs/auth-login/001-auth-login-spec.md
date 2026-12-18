# Specification: Autenticação de Usuário e Tela Inicial

**ID:** SPEC-001  
**Versão:** 1.0  
**Status:** Draft  
**Data:** 2025-01-15

---

## 1. Contexto e problema

### 1.1 Contexto
O aplicativo JustaPharma está em fase inicial de desenvolvimento. Para permitir o progresso das demais funcionalidades (leitura de código de barras, consulta de medicamentos, validação de preços), é necessário implementar uma tela de autenticação que desbloqueie o acesso à área principal do aplicativo.

### 1.2 Problema
Atualmente não existe nenhuma barreira de acesso ao aplicativo. As funcionalidades seguintes não podem ser desenvolvidas e testadas sem um fluxo de entrada que identifique o usuário e direcione para a tela inicial.

### 1.3 Objetivo
Implementar uma tela de login com validação local temporária que, após autenticação bem-sucedida, redirecione o usuário para uma tela inicial (Home) contendo saudação personalizada e um único botão de ação para "Ler código de barras". A interface deve seguir identidade visual azul/branco com tons suaves, botões arredondados, mensagens de erro em vermelho e o botão de leitura deve exibir imagem representativa de código de barras.

---

## 2. User Stories

**US-01:** Como usuário, quero informar meu usuário e senha na tela de login, para que eu possa acessar o aplicativo.

**US-02:** Como usuário, quero que o sistema valide minhas credenciais contra um banco local, para que eu possa desenvolver as próximas funcionalidades sem depender de backend.

**US-03:** Como usuário, quero ser redirecionado para uma tela inicial após o login, para que eu possa iniciar o fluxo principal do aplicativo.

**US-04:** Como usuário, quero visualizar uma saudação com meu nome na tela inicial, para que eu saiba que estou autenticado corretamente.

**US-05:** Como usuário, quero acessar a funcionalidade de leitura de código de barras a partir da tela inicial, para que eu possa identificar medicamentos.

**US-06:** Como usuário, quero visualizar mensagens de erro claras em vermelho quando as credenciais estiverem incorretas, para que eu possa corrigir minha entrada.

**US-07:** Como usuário, quero ter a opção de recuperar minha senha caso a tenha esquecido, para que eu possa recuperar o acesso à conta.

---

## 3. Requisitos funcionais

- **RF-01:** O sistema deve exibir uma tela de login contendo campos para usuário, senha, botão "Log In" e link "Esqueci minha senha".

- **RF-02:** O sistema deve validar as credenciais inseridas comparando com dados armazenados em um banco de dados local (implementação temporária para não bloquear desenvolvimento).

- **RF-03:** O sistema deve redirecionar o usuário para a tela Home quando a autenticação for bem-sucedida.

- **RF-04:** O sistema deve exibir mensagem de erro em coloração vermelha quando as credenciais forem inválidas ou campos obrigatórios não forem preenchidos.

- **RF-05:** A tela Home deve exibir uma saudação personalizada com o primeiro nome do usuário autenticado (campo `primeiro_nome` do banco JSON local).

- **RF-06:** A tela Home deve exibir um único botão de ação "Ler código de barras" com imagem representativa de um código de barras (sem navegação implementada; será desenvolvido futuramente).

- **RF-07:** A interface deve utilizar paleta de cores azul e branco com tons suaves.

- **RF-08:** Os botões devem ter aparência suave, sem bordas pontiagudas (bordas arredondadas).

- **RF-09:** O sistema deve exibir o link "Esqueci minha senha" na tela de login (sem funcionalidade implementada; será desenvolvido futuramente).

---

## 4. Critérios de aceite

**CA-01:** Quando o usuário abrir o aplicativo, o sistema deve exibir a tela de login com campos de usuário, senha, botão "Log In" e link "Esqueci minha senha".  
→ RF-01

**CA-02:** Quando o usuário preencher usuário e senha válidos e tocar no botão "Log In", o sistema deve validar as credenciais contra o banco local e, se válidas, navegar para a tela Home.  
→ RF-02, RF-03

**CA-03:** Quando o usuário preencher credenciais inválidas ou deixar campos obrigatórios vazios e tocar no botão "Log In", o sistema deve exibir mensagem de erro em vermelho e permanecer na tela de login.  
→ RF-02, RF-04

**CA-04:** Quando a autenticação for bem-sucedida, o sistema deve exibir a tela Home contendo saudação "Bem-vindo, [primeiro_nome]" (campo do banco JSON local).  
→ RF-03, RF-05

**CA-05:** Quando a tela Home for exibida, o sistema deve apresentar um único botão com rótulo "Ler código de barras" contendo uma imagem/ícone representativo de código de barras (sem navegação ao tocar; funcionalidade futura).  
→ RF-06

**CA-06:** Quando o usuário tocar no link "Esqueci minha senha" na tela de login, o sistema não deve executar nenhuma ação (funcionalidade será implementada futuramente).  
→ RF-09

**CA-07:** Quando qualquer tela for renderizada, o sistema deve aplicar paleta de cores azul e branco com tons suaves em todos os componentes visuais.  
→ RF-07

**CA-08:** Quando qualquer botão for renderizado, o sistema deve aplicar estilo com bordas arredondadas (sem cantos pontiagudos) e aparência suave.  
→ RF-08

**CA-09:** Quando houver erro de validação (campos vazios ou credenciais incorretas), o sistema deve exibir a mensagem de erro na cor vermelha.  
→ RF-04

---

## 5. Fora de escopo

- Implementação de autenticação real com backend, tokens JWT, OAuth ou qualquer serviço de identidade externo.
- Implementação efetiva do fluxo de recuperação de senha (envio de e-mail, reset, validação de token).
- Ação do link "Esqueci minha senha" e do botão "Ler código de barras" (apenas UI presente, sem comportamento).
- Funcionalidade de leitura de código de barras (scanner de câmera, processamento de imagem, permissão de câmera).
- Consulta de medicamentos, validação de preços ou integração com ANVISA/SISMED.
- Gerenciamento de sessão persistente, "Lembrar-me", logout automático ou renovação de token.
- Armazenamento seguro de credenciais (hash, criptografia, keystore/keychain).
- Suporte a biometria (impressão digital, Face ID).
- Cadastro de novo usuário (sign up).
- Múltiplos usuários ou perfis no banco local.
- Testes de integração com dispositivos físicos (apenas validação visual/comportamental em emulador).
- Internacionalização (i18n) ou suporte a múltiplos idiomas.

---

## 6. Questões em aberto

| ID | Questão | Impacto | Status |
|---|---|---|---|
| Q-01 | Qual o comportamento esperado ao clicar em "Esqueci minha senha"? (navegar para tela específica, exibir modal, apenas log, etc.) | Médio | **Resolvida** — Sem comportamento no momento; funcionalidade será desenvolvida futuramente. O link deve existir na UI mas não ter ação implementada. |
| Q-02 | Qual a estrutura do banco local para validação? (SharedPreferences, SQLite, arquivo JSON, mock hardcoded?) | Alto | **Resolvida** — Utilizar arquivo JSON simples embarcado no projeto (assets) com estrutura de usuários contendo: usuario, senha (texto puro, temporário), primeiro_nome. |
| Q-03 | O que deve acontecer ao tocar no botão "Ler código de barras" na Home? (navegar para tela de scanner — escopo de outra spec?) | Alto | **Resolvida** — Sem comportamento no momento; funcionalidade será desenvolvida futuramente (outra spec). O botão deve existir na UI mas não ter navegação implementada. |
| Q-04 | Há requisitos de acessibilidade (contraste, tamanho de fonte, leitores de tela) além da identidade visual descrita? | Médio | **Resolvida** — Não, nenhum requisito adicional no momento. |
| Q-05 | O nome do usuário exibido na saudação vem do campo "usuário" do login ou de um campo "nome completo" armazenado no banco local? | Baixo | **Resolvida** — Apenas o primeiro nome (campo `primeiro_nome`) já armazenado no banco JSON local.

---

## 7. Decisões de design (resolução de questões)

- **Banco local:** Arquivo JSON em `assets/users.json` com array de objetos `{ "usuario": "string", "senha": "string", "primeiro_nome": "string" }`. Senhas em texto puro apenas para desenvolvimento temporário.
- **Recuperação de senha:** Link presente na UI, `onTap` vazio ou log de debug apenas.
- **Botão scanner:** Presente na Home, `onPressed` vazio ou log de debug apenas.
- **Acessibilidade:** Sem requisitos adicionais além do Material 3 padrão.
- **Saudação:** Usar campo `primeiro_nome` do usuário autenticado.

---

## 8. Referências

- Constitution.md — Princípios arquiteturais, stack (Flutter, Riverpod, GoRouter, Material 3) e restrições de overengineering.
- Template de especificação: `.sdd/examples/001-example-feature-spec.md`