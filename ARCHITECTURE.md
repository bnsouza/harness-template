# Arquitetura — {{PROJECT_NAME}}

> ⚠️ Bootstrap pendente. Rode `/bootstrap` para preencher.

## Visão de alto nível

{{ARCHITECTURE_NARRATIVE}}

## Componentes principais

{{COMPONENTS}}

## Fluxos principais

{{FLOWS}}

## Decisões fundamentais

Veja `docs/adrs/` para o histórico de decisões arquiteturais. Em particular:

{{KEY_ADRS}}

## Observabilidade

{{OBSERVABILITY}}

## Deploy e infraestrutura

{{INFRA}}

---

<!--
Para o Claude Code preenchendo:
- ARCHITECTURE_NARRATIVE: 2-3 parágrafos. Como o sistema funciona em alto nível.
- COMPONENTS: lista com descrição curta de cada serviço/módulo/pacote principal.
- FLOWS: descrição dos 3-5 fluxos críticos do sistema (ex: autenticação,
  emissão de documento, processamento de pagamento). Pode incluir diagrama
  ASCII ou link para diagrama externo.
- KEY_ADRS: links para ADRs que explicam decisões fundadoras.
- OBSERVABILITY: logging, metrics, tracing, alerting (mesmo que mínimo).
- INFRA: onde roda, como faz deploy, quais ambientes existem.

Tamanho alvo: 100-300 linhas. Maior que isso, divida em ARCHITECTURE.md +
docs/architecture/<area>.md.
-->
