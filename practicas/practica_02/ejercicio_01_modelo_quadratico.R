# Ajuste preliminar quadrático. Executar a partir da raiz do repositório.
# Os dados e resultados do modelo linear são somente lidos.
diretorio <- 'practicas/practica_02/resultados'
dados <- read.csv(file.path(diretorio, 'ejercicio_01_datos.csv'))
linear <- read.csv(file.path(diretorio, 'ejercicio_01_modelo_lineal_predicciones.csv'))
coef_linear <- read.csv(file.path(diretorio, 'ejercicio_01_modelo_lineal_coeficientes.csv'))
stopifnot(all(c('distancia_m', 'Y') %in% names(dados)),
          is.numeric(dados$distancia_m), is.numeric(dados$Y),
          all(is.finite(dados$distancia_m)), all(dados$Y %in% c(0, 1)),
          identical(coef_linear$termo, c('(Intercept)', 'distancia_m')))

# Capturar e registrar os avisos do ajuste, inclusive os que não impedem a execução.
avisos <- character()
modelo <- withCallingHandlers(
  glm(Y ~ distancia_m + I(distancia_m^2), data = dados,
      family = binomial(link = 'logit'), na.action = na.fail),
  warning = function(w) {
    avisos <<- c(avisos, conditionMessage(w))
    invokeRestart('muffleWarning')
  }
)
ajustadas <- fitted(modelo)
stopifnot(isTRUE(modelo$converged), all(is.finite(ajustadas)),
          all(ajustadas >= 0 & ajustadas <= 1))

# Reutilizar as mesmas distâncias e as previsões já salvas do modelo linear.
distancias <- linear$distancia_m
stopifnot(all(is.finite(distancias)), all(distancias >= min(dados$distancia_m)),
          all(distancias <= max(dados$distancia_m)))
quadratico <- as.numeric(predict(modelo, newdata = data.frame(distancia_m = distancias),
                                type = 'response'))
verdadeira <- plogis(3 - 0.08 * distancias - 0.004 * distancias^2)
stopifnot(all(is.finite(quadratico)), all(quadratico >= 0 & quadratico <= 1),
          isTRUE(all.equal(verdadeira, linear$recebimento_verdadeiro_simulacao,
                           tolerance = 1e-12)))
comparacao <- data.frame(
  distancia_m = distancias,
  recepcao_linear = linear$recebimento_estimado,
  perda_linear = linear$perda_estimada,
  recepcao_quadratica = quadratico,
  perda_quadratica = 1 - quadratico,
  recepcao_verdadeira_simulacao = verdadeira,
  perda_verdadeira_simulacao = 1 - verdadeira
)
coeficientes <- data.frame(termo = names(coef(modelo)), estimativa = unname(coef(modelo)))
write.csv(coeficientes, file.path(diretorio, 'ejercicio_01_modelo_cuadratico_coeficientes.csv'), row.names = FALSE)
write.csv(comparacao, file.path(diretorio, 'ejercicio_01_modelos_comparacion.csv'), row.names = FALSE)

# A curva verdadeira é conhecida apenas por se tratar de dados simulados.
malha <- data.frame(distancia_m = seq(min(dados$distancia_m), max(dados$distancia_m), length.out = 400))
curva_linear <- plogis(coef_linear$estimativa[1] + coef_linear$estimativa[2] * malha$distancia_m)
curva_quadratica <- as.numeric(predict(modelo, newdata = malha, type = 'response'))
curva_verdadeira <- plogis(3 - 0.08 * malha$distancia_m - 0.004 * malha$distancia_m^2)
stopifnot(all(is.finite(curva_quadratica)), all(curva_quadratica >= 0 & curva_quadratica <= 1))
png(file.path(diretorio, 'ejercicio_01_modelos_comparacion.png'), width = 1400, height = 900, res = 150)
par(mar = c(4.5, 4.5, 1.5, 1))
plot(malha$distancia_m, curva_verdadeira, type = 'l', ylim = c(0, 1), lwd = 2.5,
     col = 'black', xlab = 'Distancia (m)', ylab = 'Probabilidad de recepción')
lines(malha$distancia_m, curva_linear, col = '#B33C32', lwd = 2.5, lty = 2)
lines(malha$distancia_m, curva_quadratica, col = '#1765A3', lwd = 2.5, lty = 3)
legend('topright', legend = c('Verdadera (simulación)', 'Modelo lineal', 'Modelo cuadrático'),
       col = c('black', '#B33C32', '#1765A3'), lwd = 2.5, lty = c(1, 2, 3), bty = 'n')
dev.off()

resumo <- capture.output({
  cat('Modelo logístico cuadrático preliminar: Y ~ distancia_m + I(distancia_m^2)\n')
  cat('Convergencia:', modelo$converged, '\n')
  cat('Avisos del ajuste:', if (length(avisos)) paste(avisos, collapse = ' | ') else 'ninguno', '\n')
  cat('Rango de probabilidades ajustadas:', range(ajustadas), '\n\n')
  print(summary(modelo))
  cat('\nCoeficientes:\n')
  print(coeficientes, row.names = FALSE, digits = 8)
  cat('\nComparación con el modelo lineal y la verdad de la simulación:\n')
  print(comparacao, row.names = FALSE, digits = 8)
})
resumo <- trimws(resumo, which = 'right')
writeLines(resumo, file.path(diretorio, 'ejercicio_01_modelo_cuadratico_resumen.txt'))
cat(paste(resumo, collapse = '\n'), '\n')
