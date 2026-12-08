# 03 — Retorno, risco e drawdown de índices europeus

**Pergunta:** qual índice europeu teve melhor relação retorno/risco entre 1991 e 1998?
**Dados:** EuStockMarkets (base R): DAX, SMI, CAC e FTSE, diários, sem download.
**Método:** retorno logarítmico anualizado (260 pregões), volatilidade, índice de Sharpe sem taxa livre de risco, drawdown máximo, correlação.

**Resultados**

| Índice | Retorno anual | Volatilidade | Sharpe | Drawdown máx. |
|---|---|---|---|---|
| DAX | 17,0% | 16,6% | 1,02 | -22,6% |
| SMI | 21,3% | 14,9% | 1,43 | -22,9% |
| CAC | 11,4% | 17,8% | 0,64 | -27,0% |
| FTSE | 11,2% | 12,8% | 0,88 | -18,3% |

- O SMI teve a melhor relação retorno/risco; o CAC, a pior.
- Gráfico em `saidas/precos_normalizados.png`.
- Os números são de um período fixo (1991–1998) e sem custos de transação.

**Como rodar:** `Rscript analise.R`.
