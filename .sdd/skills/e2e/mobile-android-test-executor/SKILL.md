---
name: "mobile-android-test-executor"
description: "Executa os testes E2E da aplicação mobile android conforme os casos de teste no input"
version: "1.0.0"
tags:
  - execucao
  - testes
mcp:
  - patrol-mcp
---

# Skill: Executor de testes mobile - Android

## Objetivo
O objetivo dessa skill é coordenar a execução de testes E2E em uma aplicação mobile android baseado no input de casos de teste

## Arquivos de contexto

## Execução dos testes
### Pré - Condições
- O usuário informou o id do dispositivo? Se sim, este dispositivo está disponível?
- Carregar em memória os *arquivos de referência*: ``.sdd\skills\e2e\mobile-android-test-executor\references\.*``
- Carregar em memória todos os *arquivos de templates*: ``.sdd\skills\e2e\mobile-android-test-executor\templates\.*``
- Diretório input contém ao menos um *arquivo de casos de teste* ``.sdd/skills/e2e/mobile-android-test-executor/input/casos-de-testes/CT-.*.md``
- Patrol MCP instalado e suas respectivas dependencias
    - Executar o comando ``patrol doctor`` com sucesso
    - Validar se o MCP está conectado

### Planejamento
- Elaborar um planejamento técnico de execução de testes *E2E*
  - Baseado nos arquivos de referencia
  - Baseado no toolset do MCP
  - Etapa da execução dos testes:
    - Ler um *arquivo de casos de teste* por vez
      - Para cada arquivo lido executar a sequencia:
          1. Executar / validar a pré condição, **Contexto (Pré-condições globais)**, caso haja
          2. Executar os cenários um por vez (Cenario 1, Cenario 2 ... Cenario N)
            2.1 - Validação a cada passo **Então** dentro do cenário, sempre evidenciando com screenshot
      
    ```mermaid
      flowchart LR
          inicio([Inicio]) --> file_read["Lê o arquivo de casos de tste"] 
          file_read --> init_app["Inicialize o apk"] 
          init_app --> execucao_ct

          subgraph execucao_ct ["Fluxo de execução - Casos de Teste"]
              inicioCenario(["Inicio"]) -->  pre_condicao["<b>Contexto:</b><br/> Executa e valida as pré condições"]
              pre_condicao --> execucao["<b>Cenário:</b><br/>Executa o cenário, validando cada passos <b>Então</b>.<br/>Evidencia cada validação com screenshot"]
              execucao --> next_cenario{"Existe próximo cenário?"}
              next_cenario -- Sim --> execucao
              next_cenario -- Não --> fimCenario(["Fim"])
          end

          execucao_ct --> next_caso_test{"Próximo arquivo de caso de teste existe?"}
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