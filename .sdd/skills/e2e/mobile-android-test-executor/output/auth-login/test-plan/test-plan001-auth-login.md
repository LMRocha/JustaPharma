# Plano de Execução de Testes E2E - Autenticação de Usuário e Tela Inicial

## Informações Gerais
- **Feature:** Autenticação de Usuário e Tela Inicial
- **Slug:** auth-login
- **Device:** emulator-5554 (sdk gphone64 x86 64)
- **App:** JustaPharma (com.justapharma.justapharma)
- **Data de Execução:** $(date)

## Arquivo de Casos de Teste
- **Input:** `.sdd/skills/e2e/mobile-android-test-executor/input/casos-de-testes/auth-login.md`
- **Total de Cenários:** 15

## Estratégia de Execução

### Pré-condições Globais (Contexto)
1. Verificar se o aplicativo JustaPharma está instalado no dispositivo
2. Verificar se o banco de dados local `assets/users.json` contém usuários válidos
3. Verificar se o dispositivo está em português (pt-BR)

### Cenários de Teste

| ID | Cenário | Tags | Tipo | Prioridade |
|----|---------|------|------|------------|
| CT-01 | Login bem-sucedido com credenciais válidas | @positivo @regressao @smoke @critico | Positivo | Crítica |
| CT-02 | Login falha com usuário inexistente | @negativo @regressao @funcional | Negativo | Alta |
| CT-03 | Login falha com senha incorreta para usuário existente | @negativo @regressao @funcional | Negativo | Alta |
| CT-04 | Login falha com campo usuário vazio | @negativo @regressao @validacao @campo_obrigatorio | Negativo | Alta |
| CT-05 | Login falha com campo senha vazio | @negativo @regressao @validacao @campo_obrigatorio | Negativo | Alta |
| CT-06 | Login falha com ambos os campos vazios | @negativo @regressao @validacao @campo_obrigatorio | Negativo | Média |
| CT-07 | Visualização da tela Home após login bem-sucedido | @positivo @regressao @ui @home | Positivo | Alta |
| CT-08 | Link "Esqueci minha senha" presente na tela de login | @positivo @regressao @ui @fora_escopo | Positivo | Baixa |
| CT-09 | Validação da identidade visual - Paleta de cores azul/branco | @positivo @regressao @ui @visual @acessibilidade | Visual | Média |
| CT-10 | Validação da identidade visual - Botões com bordas arredondadas | @positivo @regressao @ui @visual | Visual | Média |
| CT-11 | Validação de mensagem de erro em vermelho | @negativo @regressao @ui @visual @validacao | Visual | Alta |
| CT-12 | Login com diferentes usuários do banco local | @positivo @dados @regressao | Dados | Média |
| CT-13 | Comportamento do botão "Ler código de barras" na Home | @positivo @regressao @ui @fora_escopo @futuro | Positivo | Baixa |
| CT-14 | Tela de login - Elementos obrigatórios presentes | @positivo @regressao @ui @smoke | Positivo | Crítica |
| CT-15 | Tentativa de login com caracteres especiais nos campos | @negativo @regressao @validacao @borda | Negativo | Média |

## Fluxo de Execução

```mermaid
flowchart LR
    inicio([Inicio]) --> file_read["Lê arquivo auth-login.md"]
    file_read --> init_app["Inicializa o APK no emulator-5554"]
    init_app --> execucao_ct

    subgraph execucao_ct ["Fluxo de execução - Casos de Teste"]
        inicioCenario(["Inicio Cenário"]) --> pre_condicao["Contexto: Executa e valida pré-condições globais"]
        pre_condicao --> execucao["Cenário: Executa cenário validando cada passo 'Então' com screenshot"]
        execucao --> next_cenario{"Próximo cenário?"}
        next_cenario -- Sim --> execucao
        next_cenario -- Não --> fimCenario(["Fim"])
    end

    execucao_ct --> next_caso_test{"Próximo arquivo?"}
    next_caso_test -- Não --> fecha_app["Fecha o app"]
    fecha_app --> finaliza_sessao["Finaliza sessão Patrol"]
    finaliza_sessao --> fim([Fim])
```

## Configuração do Ambiente
- **Patrol CLI:** 4.10.0
- **Flutter:** 3.35.3
- **Android SDK:** C:\Users\lauro\AppData\Local\Android\Sdk
- **Device:** emulator-5554

## Observações Importantes
1. Os usuários no `assets/users.json` são: `dev` (senha: 123456) e `teste` (senha: teste)
2. Os casos de teste mencionam usuários diferentes (joao, maria, carlos, ana) - **ISSO CAUSARÁ FALHAS NOS TESTES CT-01, CT-03, CT-07, CT-12**
3. Screenshots serão capturados a cada validação de passo "Então"
4. Após cada arquivo de caso de teste, o app será reiniciado

## Critérios de Aceitação
- Todos os cenários @critico e @smoke devem passar
- Taxa de sucesso mínima: 80% dos cenários funcionais
- Falhas conhecidas devido a discrepância de dados de teste devem ser documentadas

## Relatório de Saída
- **Diretório:** `.sdd/skills/e2e/mobile-android-test-executor/output/auth-login/test-report/`
- **Arquivo:** `test-report001-auth-login.md`