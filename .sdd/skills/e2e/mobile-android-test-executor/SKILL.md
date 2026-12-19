---
name: "mobile-android-test-executor"
description: "Executa os testes E2E da aplicação mobile android conforme os casos de teste no input"
version: "1.0.0"
---

# Skill: Executor de testes mobile - Android

## Objetivo
O objetivo dessa skill é coordenar a execução de testes E2E em uma aplicação mobile android baseado no input de casos de teste

## Arquivos de contexto

## Execução dos testes
### Pré - Condições
- O usuário informou o id do dispositivo? Se sim, este dispositivo está disponível?
- Carregar em memória os *arquivos de referência*: ``.sdd\skills\e2e\mobile-android-test-executor\references\.*``
- Carregar em memória todos os *tempaltes*: ``.sdd\skills\e2e\mobile-android-test-executor\templates\.*``
- Diretório input contem casos de teste ``.sdd/skills/e2e/mobile-android-test-executor/input/casos-de-testes/<<feature_slug>>/CTNNN-.*.md`` contem ao menos um arquivo de caso de teste
- Patrol MCP instalado e dependencias
    - Executar o comando ``patrol doctor`` com sucesso
    - Validar se o MCP está conectado

### Planejamento
- Carregar em memória todos os casos de teste
- Elaborar um planejamento técnico de execução de testes *E2E*
  - Baseado nos arquivos de referencia
  - Baseado no toolset do MCP
  - Etapa da execução:
    - Baseado na quantidade de casos de teste
      - Execução sequencial (um caso de teste por vez)
    - Baseado na estrutura do caso de teste. Ordem de execução
      1. Execução das pré condições **Contexto (Pré-condições globais)**
      2. Execução dos cenarios (Cenario 1, Cenario 2 ... Cenario N)
        2.1 - Validação a cada passo **Então** dentro do cenário, sempre evidenciando com screenshot
      
    ```mermaid
      flowchart LR
          inicio([Inicio]) --> init_app["Inicialize o apk"] 
          init_app --> execucao_ct

          subgraph execucao_ct ["Fluxo de execução - Casos de Teste"]
              pre_condicao["<b>Contexto:</b><br/> Executa e valida as pré condições"] --> execucao["<b>Cenário:</b><br/>Executa o cenário, validando cada passos <b>Então</b>.<br/>Evidencia cada validação com screenshot"]
          end

          execucao_ct --> next_caso_test{"Próximo caso de teste existe?"}
          next_caso_test -- Sim --> restart_app["Reinicia o app"]
          restart_app --> execucao_ct
          next_caso_test -- Não --> fecha_app["Fecha o app"]
          fecha_app --> finaliza_sessao["Finaliza a sessão"]
          finaliza_sessao --> fim([Fim])
      ```
- Criar o arquivo com o planejamento elaborado em ``.sdd\skills\e2e\mobile-android-test-executor\output\<<feature_slug>>\test-plan\test-planNNN-<slug>.md``

### Execução
- Ler o arquivo de planejamento ``.sdd\skills\e2e\mobile-android-test-executor\output\test-plan\<<feature_slug>>\test-planNNN-<slug>.md``
- Executar os testes E2E conforme o planejamento elaborado utilizando o *Patrol MCP*
- Gerar o relatório final dos testes em ``.sdd\skills\e2e\mobile-android-test-executor\output\test-report\<<feature_slug>>\test-reportNNN-<slug>.md``