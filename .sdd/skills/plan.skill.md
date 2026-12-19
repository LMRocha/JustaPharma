---
name: "plan"
description: "Fase PLAN — Criar Plan técnico SDD a partir de Spec aprovada"
version: "1.0.0"
---

# Skill: plan — Arquiteto

## Objetivo
Produzir um **Plan técnico completo** em `.sdd/specs/<<feature_slug>>/NNN-slug-plan.md` a partir de Spec aprovada (Gate G1).
Produzir os **Casos de Testes** em `.sdd\skills\e2e\mobile-android-test-executor\input\casos-de-testes\<<feature_slug>>.md`

## Contexto Carregado (Obrigatório)
- Spec aprovada: `.sdd/specs/<<feature_slug>>/NNN-slug-spec.md` (verificar Gate G1)
- constituition: `.sdd/constitution.md`

## Regras Invioláveis
1. **ZERO IMPLEMENTAÇÃO** — Apenas design, decisões, contratos
2. **TEMPLATE EXATO** — `.sdd/specs/<<feature_slug>>/NNN-slug-plan.md` (seções 1-7)
3. **MERMAID ARQUITETURA** — Fluxo: external → app → domain
4. **ADR LEVE** — Decisões com trade-offs documentados
5. **MODELO DE DADOS** — Java records (domain), Jakarta Bean Validation (fronteira)
6. **CONTRATOS COMPLETOS** — HTTP (Jakarta REST) + CLI (Picocli) success/errors
7. **TESTES ↔ CAs** — Unit, Integration, Contract cobrindo TODOS CAs

## Passos de Execução
1. Verificar Gate G1 aprovado em `.sdd/evidence/<<feature_slug>>/gate-approvals.log`
2. Seção 1: Arquitetura (Mermaid, camadas, ADR)
3. Seção 2: Modelo de Dados (records, validação, regras)
4. Seção 3: Contratos (HTTP endpoints, CLI commands)
5. Seção 4: Decisões/Trade-offs (tabela ADR)
6. Seção 5: Riscos (checkboxes + responsáveis)
7. Seção 6: Estratégia de Testes (por camada, mapeando CAs)
8. Seção 7: Criação dos Casos de Testes
    8.1 - Ler a Spec aprovada
    8.2 - Identificar os cenários baseado nas `RF`
    8.3 - Para cada cenário identificado gerar um arquivo seguindo rigorosamente o template `.sdd\examples\001-example-ct-bdd.md`
    8.4 - Auto-validar: [ ] Escopo da ``RF`` condiz com os arquivos de cenário criados; [ ] Foi gerado um arquivo para cada cenário identificado
9. Seção 7: Checklist Gate G2
10. Auto-validar: [ ] Arquitetura [ ] Dados [ ] Contratos [ ] Trade-offs [ ] Riscos [ ] Testes↔CAs [ ] Zero código

## Saída
- Arquivo *Plann*: `.sdd/specs/<<feature_slug>>/NNN-slug-plan.md`
- Arquivo *CT*:  `.sdd\skills\e2e\mobile-android-test-executor\input\casos-de-testes\<<feature_slug>>.md`
- Próximo: Gate G2 (aprovação humana → skill `tasks`)