# Simulación de la transformación de Fisher bajo normalidad bivariada.
set.seed(42)
repeticiones <- 10000L
tamanos <- c(5, 10, 30, 100, 500)
correlaciones <- c(-0.9, -0.5, 0, 0.5, 0.9, 0.99)
resultados <- do.call(rbind, lapply(tamanos, function(n) {
  do.call(rbind, lapply(correlaciones, function(rho) {
    valores <- replicate(repeticiones, {
      x <- rnorm(n)
      y <- rho * x + sqrt(1 - rho^2) * rnorm(n)
      r <- cor(x, y)
      c(r = r, z = suppressWarnings(atanh(r)))
    })
    validas <- is.finite(valores[1, ]) & is.finite(valores[2, ])
    no_finitas_r <- sum(!is.finite(valores[1, ]))
    no_finitas_z <- sum(!is.finite(valores[2, ]))
    if (!all(validas)) warning(sprintf("n=%s, rho=%s: %s simulaciones no válidas (r no finitos: %s; z no finitos: %s)", n, rho, sum(!validas), no_finitas_r, no_finitas_z))
    vr <- var(valores[1, validas])
    vz <- var(valores[2, validas])
    tr <- (1 - rho^2)^2 / n
    t1 <- 1 / n
    tf <- 1 / (n - 3)
    data.frame(n, rho, validas = sum(validas), no_finitas_r, no_finitas_z,
               var_r = vr, teorica_r = tr, dif_abs_r = abs(vr - tr),
               dif_rel_r = abs(vr - tr) / tr,
               var_z = vz, primer_orden_z = t1, fisher_z = tf,
               dif_abs_z_primer_orden = abs(vz - t1),
               dif_rel_z_primer_orden = abs(vz - t1) / t1,
               dif_abs_z_fisher = abs(vz - tf),
               dif_rel_z_fisher = abs(vz - tf) / tf)
  }))
}))
dir.create("resultados", showWarnings = FALSE)
write.csv(resultados, "resultados/ejercicio_02.csv", row.names = FALSE)
salida <- capture.output({
  cat("Simulación Monte Carlo: semilla 42; 10000 repeticiones por escenario.\n")
  cat("Diferencias relativas: diferencia absoluta dividida por la aproximación teórica.\n")
  cat("Se utilizan pares (r, z) finitos; no se truncan correlaciones.\n\n")
  print(resultados, row.names = FALSE, digits = 6)
})
writeLines(salida, "resultados/ejercicio_02.txt", useBytes = TRUE)
cat(paste(salida, collapse = "\n"), "\n")

# Escala logarítmica para distinguir simultáneamente los cinco tamaños.
graficar <- function() {
  colores <- c("#175a9c", "#b43d2f", "#257443", "#8b4e98", "#a76c0b")
  par(mfrow = c(1, 2), mar = c(5, 5, 4, 1) + 0.1)
  for (variable in c("r", "z")) {
    empirica <- resultados[[paste0("var_", variable)]]
    teorica <- resultados[[if (variable == "r") "teorica_r" else "fisher_z"]]
    plot(NA, xlim = range(correlaciones), ylim = range(c(empirica, teorica), finite = TRUE),
         log = "y", xlab = expression("Correlación poblacional " * rho),
         ylab = "Varianza (escala logarítmica)",
         main = if (variable == "r") "Correlación de Pearson" else "Transformación de Fisher")
    for (i in seq_along(tamanos)) {
      d <- resultados[resultados$n == tamanos[i], ]
      lines(d$rho, d[[paste0("var_", variable)]], col = colores[i], lwd = 2, type = "b", pch = 16, cex = 0.6)
      lines(d$rho, d[[if (variable == "r") "teorica_r" else "fisher_z"]], col = colores[i], lwd = 2, lty = 2)
    }
    legend("bottomleft", legend = paste("n =", tamanos), col = colores, lty = 1, lwd = 2, cex = 0.7, bg = "white")
    legend("top", legend = c("Empírica", if (variable == "r") "Primer orden" else "Fisher"), lty = c(1, 2), lwd = 2, cex = 0.7, bg = "white")
  }
}
png("resultados/ejercicio_02.png", width = 1800, height = 850, res = 150)
graficar()
invisible(dev.off())
pdf("resultados/ejercicio_02.pdf", width = 12, height = 5.7)
graficar()
invisible(dev.off())
