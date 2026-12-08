# Projeto 03 — Retorno, risco e drawdown de índices europeus (1991–1998)
# Dados: EuStockMarkets (base R, sem download). Índices diários: DAX, SMI, CAC, FTSE.
data(EuStockMarkets)
precos <- as.data.frame(EuStockMarkets)
retornos <- apply(log(precos), 2, diff)          # retornos logarítmicos diários
dias_ano <- 260

resumo <- data.frame(
  indice       = colnames(precos),
  retorno_anual = colMeans(retornos) * dias_ano,
  vol_anual     = apply(retornos, 2, sd) * sqrt(dias_ano)
)
resumo$sharpe_sem_juros <- resumo$retorno_anual / resumo$vol_anual
# Maior queda do pico ao vale (drawdown máximo)
resumo$drawdown_max <- sapply(precos, function(x) min(x / cummax(x) - 1))
print(resumo, digits = 3)

correlacao <- round(cor(retornos), 2)
print(correlacao)

dir.create("saidas", showWarnings = FALSE)
write.csv(resumo, "saidas/resumo_risco_retorno.csv", row.names = FALSE)
write.csv(correlacao, "saidas/correlacao_retornos.csv")
png("saidas/precos_normalizados.png", width = 1000, height = 600)
normalizados <- sweep(as.matrix(precos), 2, as.numeric(precos[1, ]), "/") * 100
matplot(normalizados, type = "l", lty = 1, col = c("black", "red", "blue", "green"),
        xlab = "Dia", ylab = "Índice (início = 100)", main = "Índices europeus normalizados")
legend("topleft", colnames(precos), col = c("black", "red", "blue", "green"), lty = 1)
dev.off()
