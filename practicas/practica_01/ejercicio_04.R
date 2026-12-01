# Selección y diagnóstico del modelo de peso al nacer.
# Ejecutar desde el directorio de la práctica.
data("birthwt", package = "MASS")
variables <- c("bwt", "age", "lwt", "smoke", "ptl", "ht", "ui")
stopifnot(all(complete.cases(birthwt[variables])))
modelo_completo <- lm(bwt ~ age + lwt + smoke + ptl + ht + ui, data = birthwt)
recorrido <- capture.output(modelo_final <- MASS::stepAIC(modelo_completo, direction = "backward", trace = TRUE))
stopifnot(identical(rownames(model.frame(modelo_completo)), rownames(model.frame(modelo_final))))
comparacion_f <- anova(modelo_final, modelo_completo)
resumen_completo <- summary(modelo_completo)
resumen_final <- summary(modelo_final)
extraer_coef <- function(modelo, nombre) {
  cbind(modelo = nombre, termino = names(coef(modelo)),
        as.data.frame(unclass(coef(summary(modelo)))),
        as.data.frame(confint(modelo)), row.names = NULL)
}
coeficientes <- rbind(extraer_coef(modelo_completo, "Completo"), extraer_coef(modelo_final, "Final"))
names(coeficientes) <- c("modelo", "termino", "estimacion", "error_estandar", "t", "p", "ic_inferior", "ic_superior")
resumir_modelo <- function(modelo, nombre) {
  s <- summary(modelo)
  data.frame(modelo = nombre, n = nobs(modelo), coeficientes = length(coef(modelo)),
             parametros_aic = attr(logLik(modelo), "df"), AIC = AIC(modelo), BIC = BIC(modelo),
             R2 = s$r.squared, R2_ajustado = s$adj.r.squared, error_residual = s$sigma,
             F_global = unname(s$fstatistic[1]), gl_F_numerador = unname(s$fstatistic[2]),
             gl_F_denominador = unname(s$fstatistic[3]),
             p_F_global = pf(s$fstatistic[1], s$fstatistic[2], s$fstatistic[3], lower.tail = FALSE))
}
modelos <- rbind(resumir_modelo(modelo_completo, "Completo"), resumir_modelo(modelo_final, "Final"))
n <- nobs(modelo_final); k <- length(coef(modelo_final))
shapiro <- shapiro.test(residuals(modelo_final))
ncv <- car::ncvTest(modelo_final)
vif <- if (length(attr(terms(modelo_final), "term.labels")) >= 2) car::vif(modelo_final) else NULL
diagnosticos <- data.frame(prueba = c("Shapiro-Wilk", "NCV", if (is.null(vif)) "VIF no procede" else paste("VIF", names(vif))),
                           estadistico = c(unname(shapiro$statistic), unname(ncv$ChiSquare), if (is.null(vif)) NA else as.numeric(vif)),
                           gl = c(NA, unname(ncv$Df), rep(NA, if (is.null(vif)) 1 else length(vif))),
                           p = c(shapiro$p.value, ncv$p, rep(NA, if (is.null(vif)) 1 else length(vif))))
influencia <- data.frame(id = names(residuals(modelo_final)), residuo_studentizado = unname(rstudent(modelo_final)),
                         leverage = unname(hatvalues(modelo_final)), cook = unname(cooks.distance(modelo_final)))
influencia$atipico <- abs(influencia$residuo_studentizado) > 3
influencia$alto_leverage <- influencia$leverage > 2*k/n
influencia$cook_alto <- influencia$cook > 4/n
# Sensibilidad del mayor Cook si supera la referencia exploratoria.
id_max <- influencia$id[which.max(influencia$cook)]
sensibilidad <- if (max(influencia$cook) > 4/n) update(modelo_final, subset = rownames(birthwt) != id_max) else NULL
write.csv(coeficientes, "resultados/ejercicio_04_coeficientes.csv", row.names = FALSE)
write.csv(modelos, "resultados/ejercicio_04_modelos.csv", row.names = FALSE)
write.csv(diagnosticos, "resultados/ejercicio_04_diagnosticos.csv", row.names = FALSE)
write.csv(influencia, "resultados/ejercicio_04_influencia.csv", row.names = FALSE)
salida <- capture.output({
  cat("DOCUMENTACIÓN: help('birthwt', package='MASS'); edad en años, lwt en libras, bwt en gramos; ptl número de partos prematuros anteriores.\n")
  cat("smoke, ht y ui: indicadores 0 = ausencia, 1 = presencia.\n\n")
  cat("EXPLORACIÓN\n"); print(dim(birthwt)); print(sapply(birthwt, class)); print(colSums(is.na(birthwt)))
  print(summary(birthwt[variables])); print(lapply(birthwt[c("smoke", "ht", "ui")], table))
  cat("\nRECORRIDO stepAIC (extractAIC puede diferir de AIC por una constante)\n"); cat(recorrido, sep = "\n")
  cat("\n\nMODELO COMPLETO\n"); print(resumen_completo); print(confint(modelo_completo))
  cat("\nMODELO FINAL\n"); print(resumen_final); print(confint(modelo_final))
  cat("\nCOMPARACIÓN\n"); print(modelos); print(comparacion_f)
  cat("\nDIAGNÓSTICOS\n"); print(shapiro); print(ncv); print(vif)
  cat(sprintf("\nREFERENCIAS: |rstudent| > 3; leverage > %.6f; Cook > %.6f; n = %d; k = %d.\n", 2*k/n, 4/n, n, k))
  print(influencia[influencia$atipico | influencia$alto_leverage | influencia$cook_alto, ], row.names = FALSE)
  if (!is.null(sensibilidad)) {
    cat(sprintf("\nSENSIBILIDAD: sin la observación %s, mayor distancia de Cook; sin reseleccionar variables.\n", id_max))
    print(cbind(original = coef(modelo_final), sin_observacion = coef(sensibilidad), diferencia = coef(sensibilidad) - coef(modelo_final)))
    print(summary(sensibilidad))
  }
})
writeLines(salida, "resultados/ejercicio_04.txt", useBytes = TRUE)
cat(paste(salida, collapse = "\n"), "\n")

# Se conservan los nombres de fila originales como identificadores de observación.
graficar <- function() {
  par(mfrow = c(2, 2), mar = c(4.2, 4.5, 3, 1.2) + 0.1, cex = 0.85)
  ajustados <- fitted(modelo_final); residuos <- residuals(modelo_final)
  est <- rstandard(modelo_final); h <- hatvalues(modelo_final)
  etiquetas <- names(residuos)
  etiquetar <- function(x, y, indices) text(x[indices], y[indices], labels = etiquetas[indices], pos = 3, cex = 0.7)
  destacados <- order(abs(est), decreasing = TRUE)[1:3]
  plot(ajustados, residuos, ylim = range(residuos) + c(-150, 250), xlab = "Valores ajustados (g)", ylab = "Residuos (g)", main = "Residuos frente a ajustados")
  abline(h = 0, lty = 2, col = "grey50"); lines(lowess(ajustados, residuos), col = "red")
  etiquetar(ajustados, residuos, destacados)
  qq <- qqnorm(est, plot.it = FALSE)
  plot(qq$x, qq$y, ylim = range(qq$y) + c(-0.2, 0.35), xlab = "Cuantiles teóricos", ylab = "Residuos estandarizados", main = "Gráfico normal Q-Q")
  qqline(est, col = "red"); etiquetar(qq$x, qq$y, destacados)
  escala <- sqrt(abs(est))
  plot(ajustados, escala, ylim = c(0, max(escala) + 0.2), xlab = "Valores ajustados (g)", ylab = expression(sqrt(abs("Residuos estandarizados"))), main = "Escala-ubicación")
  lines(lowess(ajustados, escala), col = "red"); etiquetar(ajustados, escala, destacados)
  # Contornos de distancia de Cook para el modelo con k coeficientes.
  plot(h, est, xlim = c(0, max(h) * 1.15), xlab = "Leverage", ylab = "Residuos estandarizados", main = "Residuos frente a leverage")
  abline(h = 0, lty = 2, col = "grey50")
  hs <- seq(0.001, max(h) * 1.15, length.out = 300)
  for (d in c(4/n, 0.5, 1)) {
    contorno <- sqrt(d * k * (1 - hs) / hs)
    lines(hs, contorno, lty = 2, col = "#b34a35")
    lines(hs, -contorno, lty = 2, col = "#b34a35")
  }
  legend("topright", legend = "Cook: 4/n, 0,5 y 1", lty = 2, col = "#b34a35", cex = 0.7, bty = "n")
  etiquetar(h, est, order(cooks.distance(modelo_final), decreasing = TRUE)[1:3])
}
png("resultados/ejercicio_04.png", width = 1800, height = 1400, res = 150)
graficar(); invisible(dev.off())
pdf("resultados/ejercicio_04.pdf", width = 12, height = 9.3)
graficar(); invisible(dev.off())
