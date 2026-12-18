---
name: "implement"
description: "Fase IMPLEMENT — Executar task seguindo o loop obrigatório"
version: "1.0.0"
---

# Skill: implement — Desenvolvedor Sênior

## Objetivo
Executar **UMA task por vez** (status `READY`, deps `COMPLETED`) seguindo o loop obrigatório.

## Contexto MÍNIMO (Carregar Apenas)
- constitution: `.sdd/constitution.md`
- spec: `.sdd/specs/<<feature_slug>>/NNN-slug-spec.md`
- plan: `.sdd/specs/<<feature_slug>>/NNN-slug-plan.md`
- Task atual: `.sdd/tasks/<<feature_slug>>/NNN-slug-tasks.md` (apenas a task alvo)
- Arquivos alvo listados na task

## Loop Obrigatório (NÃO PULAR ETAPAS)

```
1. READ → Constitution + Spec + Plan + Task + Arquivos Alvo
2. CHECK DEPS → Se dependências ≠ COMPLETED: BLOCKED + aguardar
3. STATUS → READY (atualizar .sdd/tasks/<<feature_slug>>/... + execution-log.md)
4. TESTS FIRST → Escrever/atualizar testes ANTES do código (TDD)
5. IMPLEMENT → Código mínimo para passar testes + critérios de pronto
6. VALIDATE → mvn verify (compile + test + checkstyle + spotbugs + pmd)
   - Falha: ANALISAR → CORRIGIR CÓDIGO → VOLTAR AO 6
   - NUNCA alterar Spec/Plan/Task (.sdd/specs/) para fazer passar
7. REVIEW DIFF → Verificar checklist critérios de pronto (100%)
8. EVIDENCE → .sdd/evidence/task-<ID>-test-results.json + diff.patch
9. STATUS → REVIEW (timestamp + evidências em .sdd/tasks/<<feature_slug>>/... + execution-log.md)
10. GATE G4 → Aguardar aprovação humana fatia → COMPLETED
```

## Regras Invioláveis

| Regra | Ação |
|-------|------|
| Escopo Fechado | Apenas o autorizado na task. Não antecipar. |
| Testes Primeiro | TDD. Nomes: `should<Behavior>_when<Condition>_CA<X>` |
| Validações Contínuas | `mvn verify` a cada iteração. |
| Artefatos Imutáveis | `.sdd/specs/<<feature_slug>>/` NÃO ALTERAR. Erro → PARAR + issue + replan. |
| Evidências Obrigatórias | JSON: test results, diff, static analysis, coverage, criteria met. |
| Uma Task Por Vez | Não paralelizar na mesma fatia. |
| Contexto Mínimo | Carregar apenas necessário. |

## Exceções (OBRIGATÓRIO)

| Situação | Ação |
|----------|------|
| Spec/Plan ambíguo | PARAR → BLOCKED → Issue humano → NÃO assumir |
| Teste falha | Corrigir CÓDIGO. NUNCA alterar teste válido (se reflete CA) |
| Dependência indisponível | BLOCKED → Mock/stub (documentar) → Escalar se > 1 dia |
| Requisito não documentado | Se escopo → nova Spec/Plan. Se detalhe → documentar + continuar |
| Contexto ~limite | BLOCKED/PAUSED → Resumir + salvar evidências → Reiniciar fresco |

## Saída por Task
- Código e testes: Gerados nos respectivos diretorios conforme a estrutura apresentada em [constitution](../../constitution.md) seção ``5.2``
- Evidência: `.sdd/evidence/<<feature_slug>>/task-<ID>-test-results.json`
- Diff: `.sdd/evidence/<<feature_slug>>/task-<ID>-diff.patch`
- Status atualizado: `.sdd/tasks/<<feature_slug>>/NNN-slug-tasks.md`
- Log: `.sdd/tasks/<<feature_slug>>/execution-log.md`