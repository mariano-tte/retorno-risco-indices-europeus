# Retorno, risco e drawdown de índices europeus

Comparação de retorno, volatilidade, índice de Sharpe e queda máxima de quatro índices de bolsa europeus.

## Pergunta

Qual índice europeu teve a melhor relação retorno/risco entre 1991 e 1998?

## Dados

`EuStockMarkets` (base do R): cotações diárias de DAX (Alemanha), SMI (Suíça), CAC (França) e FTSE (Reino Unido). Não requer download.

## Metodologia

- Retorno logarítmico diário, anualizado com 260 pregões.
- Volatilidade anualizada (desvio-padrão × √260).
- Índice de Sharpe sem taxa livre de risco (retorno anual / volatilidade).
- Drawdown máximo: maior queda do pico ao vale da série de preços.
- Correlação entre os retornos diários.

## Resultados

| Índice | Retorno anual | Volatilidade | Sharpe | Drawdown máximo |
|---|---|---|---|---|
| DAX | 17,0% | 16,6% | 1,02 | -22,6% |
| SMI | 21,3% | 14,9% | 1,43 | -22,9% |
| CAC | 11,4% | 17,8% | 0,64 | -27,0% |
| FTSE | 11,2% | 12,8% | 0,88 | -18,3% |

O SMI teve a melhor relação retorno/risco; o CAC, a pior. O gráfico `saidas/precos_normalizados.png` mostra os preços normalizados (início = 100).

## Limitações

- Período fixo e curto; resultados não se projetam para o futuro.
- Não considera custos de transação, dividendos nem taxa livre de risco.
- Índice de Sharpe calculado sem taxa livre de risco, o que o torna uma métrica simplificada.

## Estrutura

- `analise.R`: script completo.
- `saidas/`: resumo de risco e retorno, correlações e gráfico.

## Como reproduzir

Requer apenas R base.

```bash
Rscript analise.R
```
