# spec: <título da feature>

**Módulo:** <nome> · **Autor:** <quem> · **Status:** rascunho | em-revisão | aprovado | implementado · **Data:** YYYY-MM-DD

## Objetivo

1-2 frases. O que essa feature/mudança entrega e para quem.

## Entrada

Contratos de input. Para APIs: shape do request. Para UI: estado/props/eventos.

## Saída

Contratos de output. Para APIs: shape do response + status codes. Para UI: efeitos colaterais visíveis.

## Regras de negócio

1. ... (numeradas; cada regra deve ser testável)
2. ...
3. ...

## Edge cases

- Falha de input: ...
- Falha de dependência externa: ...
- Concorrência / race conditions: ...
- Estados degradados: ...

## Plano de testes

- Fixtures: `<paths>`
- Casos críticos:
  - Happy path
  - Falhas de edge cases acima
  - Cobertura mínima: N%

## Não-objetivos

- Esta feature **não** ...
- (Anti scope-creep. Liste explicitamente para travar discussão depois.)

## Riscos e mitigações

- **Risco:** ... → **Mitigação:** ...

## Plano de rollout

- Feature flag?
- Migration zero-downtime?
- Backwards compatibility?
- Comunicação aos usuários?

## Decisões pendentes

- [ ] ... (ok ter pendências; estar explícito é o ponto)
