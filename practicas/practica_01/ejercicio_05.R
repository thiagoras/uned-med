# Multicolinealidad: regresión y predicción fuera de muestra.
set.seed(42)
n <- 200L
repeticiones <- 1000L
correlaciones <- c(0, 0.5, 0.9, 0.99, 0.999)

# Inicio del núcleo de simulación.
generar_datos <- function(n, rho) {
  x1 <- rnorm(n)
  x2 <- rho * x1 + sqrt(1 - rho^2) * rnorm(n)
  error <- rnorm(n, mean = 0, sd = 2)
  y <- 10 + 3 * x1 + 3 * x2 + error
  data.frame(x1, x2, y)
}
simular <- function(rho) {
  entrenamiento <- generar_datos(n, rho)
  prueba <- generar_datos(n, rho) # Nueva extracción independiente.
  modelo <- lm(y ~ x1 + x2, data = entrenamiento)
  resumen <- summary(modelo)
  intervalo <- confint(modelo)
  vif <- car::vif(modelo)
  r <- cor(entrenamiento$x1, entrenamiento$x2)
  stopifnot(!identical(entrenamiento, prueba), abs(r) <= 1,
            isTRUE(all.equal(unname(vif), rep(1 / (1 - r^2), 2))))
  b <- coef(modelo); tabla <- coef(resumen)
  c(correlacion = r, b0 = b[1], b1 = b[2], b2 = b[3],
    se0 = tabla[1, 2], se1 = tabla[2, 2], se2 = tabla[3, 2],
    li0 = intervalo[1, 1], li1 = intervalo[2, 1], li2 = intervalo[3, 1],
    ls0 = intervalo[1, 2], ls1 = intervalo[2, 2], ls2 = intervalo[3, 2],
    p0 = tabla[1, 4], p1 = tabla[2, 4], p2 = tabla[3, 4],
    vif1 = vif[1], vif2 = vif[2], r2 = resumen$r.squared,
    r2_ajustado = resumen$adj.r.squared,
    rmse_entrenamiento = sqrt(mean(residuals(modelo)^2)),
    rmse_prueba = sqrt(mean((prueba$y - predict(modelo, newdata = prueba))^2)),
    suma = b[2] + b[3]) |> unname()
}
# Fin del núcleo de simulación.
columnas <- c("correlacion", "b0", "b1", "b2", "se0", "se1", "se2", "li0", "li1", "li2", "ls0", "ls1", "ls2", "p0", "p1", "p2", "vif1", "vif2", "r2", "r2_ajustado", "rmse_entrenamiento", "rmse_prueba", "suma")
resultados <- do.call(rbind, lapply(correlaciones, function(rho) {
  valores <- t(replicate(repeticiones, simular(rho)))
  colnames(valores) <- columnas
  data.frame(rho = rho, repeticion = seq_len(repeticiones), valores)
}))
stopifnot(nrow(resultados) == length(correlaciones) * repeticiones,
          all(table(resultados$rho) == repeticiones),
          all(is.finite(as.matrix(resultados))), all(abs(resultados$correlacion) <= 1),
          all(resultados$vif1 >= 1), all(resultados$se1 > 0), all(resultados$se2 > 0),
          all(resultados$li1 <= resultados$b1 & resultados$b1 <= resultados$ls1),
          all(resultados$li2 <= resultados$b2 & resultados$b2 <= resultados$ls2),
          all(resultados$p0 >= 0 & resultados$p0 <= 1),
          all(resultados$p1 >= 0 & resultados$p1 <= 1), all(resultados$p2 >= 0 & resultados$p2 <= 1),
          all(resultados$rmse_entrenamiento >= 0 & resultados$rmse_prueba >= 0),
          isTRUE(all.equal(resultados$suma, resultados$b1 + resultados$b2)))
resumir <- function(d) {
  r <- data.frame(rho = d$rho[1], n = n, repeticiones = nrow(d),
                  correlacion_media = mean(d$correlacion), vif_mediano = median(d$vif1),
                  vif_teorico = 1 / (1 - d$rho[1]^2),
                  r2_medio = mean(d$r2), r2_ajustado_medio = mean(d$r2_ajustado),
                  rmse_entrenamiento_medio = mean(d$rmse_entrenamiento),
                  rmse_prueba_medio = mean(d$rmse_prueba), suma_media = mean(d$suma), suma_sd = sd(d$suma))
  for (j in 0:2) {
    b <- d[[paste0("b", j)]]; se <- d[[paste0("se", j)]]
    li <- d[[paste0("li", j)]]; ls <- d[[paste0("ls", j)]]
    verdad <- if (j == 0) 10 else 3
    r[[paste0("b", j, "_media")]] <- mean(b)
    r[[paste0("b", j, "_sd")]] <- sd(b)
    r[[paste0("b", j, "_sesgo")]] <- mean(b) - verdad
    r[[paste0("b", j, "_se_medio")]] <- mean(se)
    r[[paste0("b", j, "_ic_amplitud_media")]] <- mean(ls - li)
    r[[paste0("b", j, "_signo_contrario")]] <- mean(b < 0)
    r[[paste0("b", j, "_cobertura")]] <- mean(li <= verdad & verdad <= ls)
  }
  r
}
resumen <- do.call(rbind, lapply(correlaciones, function(rho) resumir(resultados[resultados$rho == rho, ])))
write.csv(resumen, "resultados/ejercicio_05.csv", row.names = FALSE)
salida <- capture.output({
  cat("Simulación: semilla 42, 1000 repeticiones, n de entrenamiento y prueba = 200.\n")
  cat("Las muestras de prueba se generan mediante extracciones nuevas; no se reutiliza entrenamiento.\n")
  cat("La desviación entre repeticiones y el error estándar medio son medidas distintas.\n\n")
  print(resumen, row.names = FALSE, digits = 6)
  cat("\nRangos de indicadores individuales por escenario:\n")
  for (rho in correlaciones) {
    d <- resultados[resultados$rho == rho, ]
    cat("\nrho =", rho, "\n")
    print(summary(d[, c("correlacion", "b0", "b1", "b2", "se0", "se1", "se2", "li0", "li1", "li2", "ls0", "ls1", "ls2", "p0", "p1", "p2", "vif1", "vif2", "r2", "r2_ajustado", "rmse_entrenamiento", "rmse_prueba", "suma")]))
  }
})
writeLines(salida, "resultados/ejercicio_05.txt", useBytes = TRUE)
cat(paste(capture.output(print(resumen, row.names = FALSE, digits = 5)), collapse = "\n"), "\n")

graficar <- function() {
  par(mfrow = c(2, 2), mar = c(4.2, 4.8, 3, 1) + 0.1, cex = 0.85)
  etiquetas <- c("0", "0,5", "0,9", "0,99", "0,999")
  x <- seq_along(correlaciones)
  plot(x, resumen$vif_teorico, log = "y", type = "b", pch = 16, xaxt = "n", xlab = "Correlación poblacional", ylab = "VIF (escala logarítmica)", main = "A. Inflación de varianza", ylim = range(c(resumen$vif_teorico, resumen$vif_mediano)))
  axis(1, x, etiquetas); lines(x, resumen$vif_mediano, type = "b", pch = 1, lty = 2, col = "#b33d30")
  legend("topleft", c("Teórico", "Mediana muestral"), col = c("black", "#b33d30"), lty = 1:2, pch = c(16, 1), bty = "n", cex = 0.8)
  grupos <- unlist(lapply(correlaciones, function(rho) list(resultados$b1[resultados$rho == rho], resultados$b2[resultados$rho == rho])), recursive = FALSE)
  boxplot(grupos, at = as.vector(rbind(x - 0.18, x + 0.18)), boxwex = 0.28, col = rep(c("#8bb7da", "#e4a18c"), 5), outline = FALSE, xaxt = "n", xlab = "Correlación poblacional", ylab = "Coeficientes estimados", main = "B. Coeficientes individuales")
  axis(1, x, etiquetas); abline(h = 3, lty = 2); legend("topleft", c("X1", "X2", "Valor verdadero"), fill = c("#8bb7da", "#e4a18c", NA), border = c("black", "black", NA), lty = c(NA, NA, 2), bty = "n", cex = 0.75)
  boxplot(split(resultados$suma, factor(resultados$rho, levels = correlaciones)), names = etiquetas, outline = FALSE, col = "#9bc8a0", xlab = "Correlación poblacional", ylab = "Suma de coeficientes", main = "C. Suma de coeficientes")
  abline(h = 6, lty = 2)
  boxplot(split(resultados$rmse_prueba, factor(resultados$rho, levels = correlaciones)), names = etiquetas, outline = FALSE, col = "#c5afd5", xlab = "Correlación poblacional", ylab = "RMSE de prueba", main = "D. Predicción independiente")
}
png("resultados/ejercicio_05.png", width = 1800, height = 1400, res = 150)
graficar(); invisible(dev.off())
pdf("resultados/ejercicio_05.pdf", width = 12, height = 9.3)
graficar(); invisible(dev.off())
