---
name: "tasks"
description: "Fase TASKS — Decompor Plan SDD em tasks executáveis"
version: "1.0.0"
---

# Skill: tasks — Tech Lead

## Objetivo
Decompor Plan aprovado em **tasks atômicas, ordenadas, verificáveis** em `.sdd/specs/<<feature_slug>>/NNN-slug-tasks.md` + `.sdd/tasks/<<feature_slug>>/NNN-slug-tasks.md`.

## Contexto Carregado (Obrigatório)
- Plan:  aprovado (Gate G2) `.sdd/specs/<<feature_slug>>/NNN-slug-plan.md`
- Spec: `.sdd/specs/<<feature_slug>>/NNN-slug-spec.md`
- Constitution: `.sdd/constitution.md`

## Regras Invioláveis
1. **ATOMICIDADE** — 1 task = 1 commit. Se > 4h, dividir
2. **TESTABILIDADE** — Se critério de pronto atendidos = passa
3. **INDEPENDÊNCIA** — Tasks paralelas não compartilham arquivos. Deps explícitas
4. **ORDENAÇÃO** — Topológica (DAG). Sem deps = `READY`
5. **RASTREABILIDADE** — Cada task referencia RFs e CAs. Zero órfãs
6. **FORMATO DUAL** — `.sdd/specs/<<feature_slug>>/` (imutável) + `.sdd/tasks/<<feature_slug>>/` (mutável status)
7. **CAMPOS OBRIGATÓRIOS** — ID, Objetivo, Requisitos, CAs, Dependências, Arquivos, Critério de Pronto, Restrições, Status
8. **TEMPLATE** — Seguir o modelo de template de exemplo ``../examples/001-example-feature-tasks.md``

## Passos de Execução
1. Ler Plan + Spec + Constitution
2. Criar tasks por camada cobrindo todos RFs/CAs
3. Definir dependências (DAG)
4. Critérios de pronto objetivos (compile, test, static analysis, regras)
5. Arquivos esperados por task
6. Versão imutável: `.sdd/specs/<<feature_slug>>/NNN-slug-tasks.md`
7. Versão executável: `.sdd/tasks/<<feature_slug>>/NNN-slug-tasks.md` (status `PENDING`)
8. Auto-validar: [ ] Atomicidade [ ] Testabilidade [ ] DAG [ ] Rastreabilidade [ ] Critérios objetivos [ ] Cobertura completa

## Saída
- `.sdd/specs/<<feature_slug>>/NNN-slug-tasks.md` (snapshot)
- `.sdd/tasks/<<feature_slug>>/NNN-slug-tasks.md` (estado executável)
- Próximo: Gate G3 (aprovação humana → skill `implement`)