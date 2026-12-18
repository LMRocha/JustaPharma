---
name: "specify"
description: "Fase SPECIFY — Criar Spec SDD a partir de necessidade do usuário"
version: "1.0.0"
---

# Skill: specify — Analista de Requisitos

## Objetivo
Produzir uma **Spec completa e aprovável**.

## Contexto Carregado (Obrigatório)
- `.sdd/constitution.md`
- Necessidade do usuário (Informada via prompt): `{{user_need}}`

## Regras Invioláveis
1. **NENHUM CÓDIGO** — Zero implementação, arquitetura, decisões técnicas
2. **TEMPLATE EXATO** — ``../examples/001-example-feature-spec.md``
3. **EARS PARA CAs** — `Quando <evento>, o sistema deve <resposta>`
4. **RFs/CA NUMERADOS** — RF-1, RF-2... / CA-1, CA-2... Cada RF ≥ 1 CA
4. **FORA DE ESCOPO** — Mínimo 3 itens ou "Nenhum identificado"
5. **QUESTÕES ABERTAS** — Se ambíguo: PARE + liste perguntas. NÃO ASSUMA.

## Passos de Execução
1. Analisar necessidade do usuário
2. Seção 1: Contexto/Problema
3. Seção 2: User Stories ("Como [papel], quero [objetivo], para [benefício]")
4. Seção 3: RFs testáveis, numerados
5. Seção 4: CAs EARS cobrindo TODOS RFs
6. Seção 5: Não-funcionais (se aplicável)
7. Seção 6: Fora de Escopo (explícito)
8. Seção 7: Questões em Aberto (bloqueadores para Plan)
9. Seção 8: Referências
10. Auto-validar: 
    - [ ] US↔RFs 
    - [ ] RFs↔CAs 
    - [ ] CAs testáveis 
    - [ ] Zero impl

## Saída
- Arquivo: `.sdd/specs/<<feature_slug>>/NNN-slug-spec.md`
- Próximo: Gate G1 (aprovação humana → skill `plan`)