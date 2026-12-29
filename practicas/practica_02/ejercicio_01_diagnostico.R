# Comparación y diagnóstico de los modelos. Ejecutar desde la raíz del repositorio.
# Los archivos anteriores solo se leen; los nuevos resultados se guardan por separado.
diretorio <- 'practicas/practica_02/resultados'
dados <- read.csv(file.path(diretorio, 'ejercicio_01_datos.csv'))
stopifnot(all(c('distancia_m', 'Y') %in% names(dados)),
          is.numeric(dados$distancia_m), all(is.finite(dados$distancia_m)),
          all(dados$distancia_m >= 1 & dados$distancia_m <= 30),
          all(dados$Y %in% c(0, 1)))

# Registrar los avisos emitidos por cada ajuste glm.
ajustar <- function(formula) {
  avisos <- character()
  modelo <- withCallingHandlers(
    glm(formula, data = dados, family = binomial(link = 'logit'), na.action = na.fail),
    warning = function(w) {
      avisos <<- c(avisos, conditionMessage(w))
      invokeRestart('muffleWarning')
    }
  )
  list(modelo = modelo, avisos = avisos)
}
ajustes <- list(lineal = ajustar(Y ~ distancia_m),
                cuadratico = ajustar(Y ~ distancia_m + I(distancia_m^2)))
modelos <- lapply(ajustes, function(x) x$modelo)
stopifnot(all(vapply(modelos, function(m) isTRUE(m$converged), logical(1))),
          all(vapply(modelos, function(m) all(is.finite(fitted(m))) &&
                       all(fitted(m) >= 0 & fitted(m) <= 1), logical(1))))

# Verificar que los reajustes reproduzcan los coeficientes guardados.
for (nome in names(modelos)) {
  anterior <- read.csv(file.path(diretorio, paste0('ejercicio_01_modelo_', nome, '_coeficientes.csv')))
  stopifnot(identical(anterior$termo, names(coef(modelos[[nome]]))),
            isTRUE(all.equal(anterior$estimativa, unname(coef(modelos[[nome]])), tolerance = 1e-10)))
}

# Prueba de razón de verosimilitudes para modelos binomiales anidados.
comparacao <- anova(modelos$lineal, modelos$cuadratico, test = 'Chisq')
diferencas <- abs(fitted(modelos$cuadratico) - fitted(modelos$lineal))
medidas_diferenca <- c(media = mean(diferencas), mediana = median(diferencas),
                       p95 = unname(quantile(diferencas, 0.95)), maximo = max(diferencas))

# Residuos individuales y medidas de influencia de cada modelo.
n <- nrow(dados)
residuos <- list()
influencia <- list()
for (nome in names(modelos)) {
  m <- modelos[[nome]]
  residuos[[nome]] <- data.frame(respuesta = residuals(m, type = 'response'),
                                  pearson = residuals(m, type = 'pearson'),
                                  deviance = residuals(m, type = 'deviance'))
  cook <- cooks.distance(m)
  leverage <- hatvalues(m)
  p <- length(coef(m))
  influencia[[nome]] <- data.frame(modelo = nome, parametros = p,
                                  umbral_cook = 4 / n, n_cook_mayor = sum(cook > 4 / n),
                                  max_cook = max(cook), fila_max_cook = which.max(cook),
                                  umbral_leverage = 2 * p / n,
                                  n_leverage_mayor = sum(leverage > 2 * p / n),
                                  max_leverage = max(leverage), fila_max_leverage = which.max(leverage))
  # Gráficos individuales completos: dos bandas son inherentes a los datos binarios.
  png(file.path(diretorio, paste0('ejercicio_01_diagnostico_residuos_', nome, '.png')),
      width = 1600, height = 1900, res = 150)
  par(mfrow = c(3, 2), mar = c(4, 4, 2, 1))
  titulos <- c(respuesta = 'Respuesta', pearson = 'Pearson', deviance = 'Deviance')
  for (tipo in names(residuos[[nome]])) {
    for (eixo in c('distancia', 'ajustada')) {
      x <- if (eixo == 'distancia') dados$distancia_m else fitted(m)
      rotulo <- if (eixo == 'distancia') 'Distancia (m)' else 'Probabilidad ajustada'
      plot(x, residuos[[nome]][[tipo]], pch = 16, cex = 0.22,
           col = rgb(0.05, 0.25, 0.45, 0.12), xlab = rotulo,
           ylab = paste('Residuo de', titulos[tipo]), main = paste(nome, '-', titulos[tipo]))
      abline(h = 0, col = 'firebrick', lty = 2)
    }
  }
  dev.off()
}
resumo_residuos <- do.call(rbind, lapply(names(residuos), function(nome) {
  do.call(rbind, lapply(names(residuos[[nome]]), function(tipo) {
    x <- residuos[[nome]][[tipo]]
    data.frame(modelo = nome, residuo = tipo, minimo = min(x),
               q1 = unname(quantile(x, .25)), mediana = median(x), media = mean(x),
               q3 = unname(quantile(x, .75)), maximo = max(x))
  }))
}))
influencia <- do.call(rbind, influencia)

# Las mismas seis franjas de la simulación: [1,5], (5,10], ..., (25,30].
faixa <- cut(dados$distancia_m, breaks = c(1, 5, 10, 15, 20, 25, 30),
             include.lowest = TRUE, right = TRUE)
grupos <- do.call(rbind, lapply(levels(faixa), function(f) {
  i <- which(faixa == f)
  observado <- mean(dados$Y[i])
  pl <- mean(fitted(modelos$lineal)[i])
  pq <- mean(fitted(modelos$cuadratico)[i])
  data.frame(franja = f, n = length(i), distancia_media = mean(dados$distancia_m[i]),
             observada = observado, lineal = pl, cuadratico = pq,
             diferencia_observada_lineal = observado - pl,
             diferencia_observada_cuadratico = observado - pq)
}))
stopifnot(sum(grupos$n) == n)

# Residuos agrupados: la escala usa varianzas Bernoulli individuales ajustadas.
residuos_agrupados <- do.call(rbind, lapply(levels(faixa), function(f) {
  i <- which(faixa == f)
  do.call(rbind, lapply(names(modelos), function(nome) {
    p <- fitted(modelos[[nome]])[i]
    r <- dados$Y[i] - p
    data.frame(franja = f, n = length(i), modelo = nome,
               residuo_medio = mean(r), z = sum(r) / sqrt(sum(p * (1 - p))))
  }))
}))
pearson_gl <- data.frame(modelo = names(modelos), razon = vapply(modelos, function(m)
  sum(residuals(m, type = 'pearson')^2) / df.residual(m), numeric(1)))

# Exclusiones auxiliares, sin cambiar datos ni el modelo final completo.
cook_q <- cooks.distance(modelos$cuadratico)
orden_cook <- order(cook_q, decreasing = TRUE)
sensibilidad <- do.call(rbind, lapply(c(1, 10), function(k) {
  auxiliar <- glm(Y ~ distancia_m + I(distancia_m^2), data = dados[-orden_cook[seq_len(k)], ],
                  family = binomial(link = 'logit'), na.action = na.fail)
  stopifnot(isTRUE(auxiliar$converged))
  prediccion <- predict(auxiliar, newdata = dados, type = 'response')
  data.frame(excluidos = k, max_diferencia_pp = 100 * max(abs(prediccion - fitted(modelos$cuadratico))))
}))
coef_q <- summary(modelos$cuadratico)$coefficients
odds_q <- data.frame(distancia_inicial = c(2, 20),
                     odds_ratio = exp(coef(modelos$cuadratico)[2] + coef(modelos$cuadratico)[3] * (2 * c(2, 20) + 1)))
write.csv(residuos_agrupados, file.path(diretorio, 'ejercicio_01_residuos_agrupados.csv'), row.names = FALSE)
write.csv(sensibilidad, file.path(diretorio, 'ejercicio_01_sensibilidad.csv'), row.names = FALSE)
write.csv(pearson_gl, file.path(diretorio, 'ejercicio_01_pearson_gl.csv'), row.names = FALSE)
png(file.path(diretorio, 'ejercicio_01_residuos_agrupados.png'), width = 1500, height = 950, res = 150)
par(mar = c(5, 4.5, 2, 1))
plot(c(0.5, 6.5), range(c(-2, 2, residuos_agrupados$z)) * 1.1, type = 'n', xaxt = 'n',
     xlab = 'Franja de distancia (m)', ylab = 'Residuo agrupado estandarizado',
     main = 'Residuos agrupados por franja')
axis(1, at = 1:6, labels = levels(faixa))
abline(h = 0, lwd = 1.5); abline(h = c(-2, 2), lty = 2, col = 'grey45')
for (j in seq_along(modelos)) {
  nome <- names(modelos)[j]
  points((1:6) + c(-0.08, 0.08)[j], residuos_agrupados$z[residuos_agrupados$modelo == nome],
         pch = c(17, 16)[j], col = c('#B33C32', '#1765A3')[j], cex = 1.25)
}
legend('topright', c('Lineal', 'Cuadrático', 'Referencias ±2'),
       col = c('#B33C32', '#1765A3', 'grey45'), pch = c(17, 16, NA),
       lty = c(NA, NA, 2), bty = 'n')
dev.off()

# El gráfico compara proporciones y medias calculadas en cada franja.
png(file.path(diretorio, 'ejercicio_01_diagnostico_franjas.png'), width = 1500, height = 950, res = 150)
par(mar = c(5, 4.5, 1.5, 1))
matplot(grupos$distancia_media, grupos[c('observada', 'lineal', 'cuadratico')],
        type = 'b', pch = c(16, 17, 15), lty = c(1, 2, 3), lwd = 2,
        col = c('black', '#B33C32', '#1765A3'), ylim = c(0, 1),
        xlab = 'Distancia media en cada franja (m)', ylab = 'Proporción de recepción')
legend('topright', c('Observada', 'Modelo lineal', 'Modelo cuadrático'),
       col = c('black', '#B33C32', '#1765A3'), pch = c(16, 17, 15),
       lty = c(1, 2, 3), lwd = 2, bty = 'n')
dev.off()

# Los umbrales 4/n y 2p/n son referencias exploratorias, no reglas de exclusión.
write.csv(resumo_residuos, file.path(diretorio, 'ejercicio_01_diagnostico_residuos.csv'), row.names = FALSE)
write.csv(grupos, file.path(diretorio, 'ejercicio_01_diagnostico_franjas.csv'), row.names = FALSE)
write.csv(influencia, file.path(diretorio, 'ejercicio_01_diagnostico_influencia.csv'), row.names = FALSE)
resumo <- capture.output({
  cat('Convergencia y avisos:\n')
  for (nome in names(ajustes)) cat(nome, ': convergencia = ', ajustes[[nome]]$modelo$converged,
    '; avisos = ', if (length(ajustes[[nome]]$avisos)) paste(ajustes[[nome]]$avisos, collapse = ' | ') else 'ninguno', '\n', sep = '')
  cat('\nComparación de deviances (prueba de razón de verosimilitudes):\n')
  print(comparacao, digits = 10)
  cat('Valor p numérico:', format(comparacao[['Pr(>Chi)']][2], digits = 10), '\n')
  cat('\nDiferencias absolutas en probabilidades ajustadas para los 30000 paquetes:\n')
  print(medidas_diferenca, digits = 10)
  cat('\nResúmenes numéricos de residuos:\n')
  print(resumo_residuos, row.names = FALSE, digits = 8)
  cat('\nProporciones por franja:\n')
  print(grupos, row.names = FALSE, digits = 8)
  cat('\nResiduos agrupados estandarizados:\n'); print(residuos_agrupados, row.names = FALSE, digits = 8)
  cat('\nPearson al cuadrado / grados de libertad:\n'); print(pearson_gl, row.names = FALSE, digits = 8)
  cat('\nSensibilidad, variación máxima en puntos porcentuales:\n'); print(sensibilidad, row.names = FALSE, digits = 8)
  cat('\nCoeficientes cuadráticos y errores estándar:\n'); print(coef_q, digits = 8)
  cat('\nOdds ratio por metro en distancias ilustrativas:\n'); print(odds_q, row.names = FALSE, digits = 8)
  cat('\nInfluencia (umbrales orientativos):\n')
  print(influencia, row.names = FALSE, digits = 8)
})
resumo <- trimws(resumo, which = 'right')
writeLines(resumo, file.path(diretorio, 'ejercicio_01_diagnostico_resumen.txt'))
cat(paste(resumo, collapse = '\n'), '\n')
