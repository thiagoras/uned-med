# Ajuste preliminar: executar a partir da raiz do repositório.
# Não modifica os dados gerados pelo script de simulação.
diretorio <- 'practicas/practica_02/resultados'
dados <- read.csv(file.path(diretorio, 'ejercicio_01_datos.csv'))

# Conferir as colunas efetivamente utilizadas e evitar exclusões silenciosas.
stopifnot(all(c('distancia_m', 'Y') %in% names(dados)),
          is.numeric(dados$distancia_m), is.numeric(dados$Y),
          all(is.finite(dados$distancia_m)), all(dados$Y %in% c(0, 1)))

# A resposta é o recebimento (1); a única variável explicativa é a distância.
modelo <- glm(Y ~ distancia_m, data = dados, family = binomial(link = 'logit'),
              na.action = na.fail)
probabilidades_ajustadas <- fitted(modelo)
stopifnot(isTRUE(modelo$converged),
          all(is.finite(probabilidades_ajustadas)),
          all(probabilidades_ajustadas >= 0 & probabilidades_ajustadas <= 1))

# As odds ratios são as exponenciais dos coeficientes estimados.
coeficientes <- data.frame(
  termo = names(coef(modelo)),
  estimativa = unname(coef(modelo)),
  odds_ratio = unname(exp(coef(modelo)))
)

# Os pontos ilustrativos ficam dentro do intervalo efetivamente observado.
distancias <- c(2, 5, 10, 15, 20, 25, 29)
stopifnot(all(distancias >= min(dados$distancia_m)),
          all(distancias <= max(dados$distancia_m)))
recebimento <- as.numeric(predict(modelo, newdata = data.frame(distancia_m = distancias),
                                  type = 'response'))
# Esta fórmula conhecida gera as probabilidades verdadeiras da simulação;
# ela não participa do ajuste e não é uma estimativa a partir dos dados.
verdadeira <- plogis(3 - 0.08 * distancias - 0.004 * distancias^2)
stopifnot(all(is.finite(recebimento)), all(recebimento >= 0 & recebimento <= 1))
comparacao <- data.frame(distancia_m = distancias,
                         recebimento_estimado = recebimento,
                         perda_estimada = 1 - recebimento,
                         recebimento_verdadeiro_simulacao = verdadeira,
                         perda_verdadeira_simulacao = 1 - verdadeira)

write.csv(coeficientes, file.path(diretorio, 'ejercicio_01_modelo_lineal_coeficientes.csv'),
          row.names = FALSE)
write.csv(comparacao, file.path(diretorio, 'ejercicio_01_modelo_lineal_predicciones.csv'),
          row.names = FALSE)
resumo <- capture.output({
  cat('Modelo logístico lineal preliminar: Y ~ distancia_m\n')
  cat('Convergencia:', modelo$converged, '\n')
  cat('Rango de probabilidades ajustadas:', range(probabilidades_ajustadas), '\n\n')
  print(summary(modelo))
  cat('\nCoeficientes y odds ratios:\n')
  print(coeficientes, row.names = FALSE, digits = 8)
  cat('\nComparación con probabilidades verdaderas de la simulación:\n')
  print(comparacao, row.names = FALSE, digits = 8)
})
resumo <- trimws(resumo, which = 'right')
writeLines(resumo, file.path(diretorio, 'ejercicio_01_modelo_lineal_resumen.txt'))
cat(paste(resumo, collapse = '\n'), '\n')
