# Intervalos bilaterales para una proporción binomial.
calcular_intervalos <- function(x, n, nivel_confianza = 0.95) {
  valido <- function(valor) is.numeric(valor) && length(valor) == 1L &&
    !is.na(valor) && is.finite(valor)
  if (!valido(n) || n <= 0 || n != floor(n)) stop("n debe ser un entero positivo y finito")
  if (!valido(x) || x < 0 || x != floor(x) || x > n) stop("x debe ser un entero finito entre 0 y n")
  if (!valido(nivel_confianza) || nivel_confianza <= 0 || nivel_confianza >= 1)
    stop("El nivel de confianza debe estar entre 0 y 1, sin incluirlos")

  prevalencia <- x / n
  exacto <- binom.test(x, n, conf.level = nivel_confianza)$conf.int
  z <- qnorm(1 - (1 - nivel_confianza) / 2)
  margen <- z * sqrt(prevalencia * (1 - prevalencia) / n)
  data.frame(n = n, x = x, prevalencia = prevalencia,
             cp_inferior = exacto[1], cp_superior = exacto[2],
             cp_amplitud = exacto[2] - exacto[1],
             wald_inferior = prevalencia - margen, wald_superior = prevalencia + margen,
             wald_amplitud = 2 * margen)
}

# Los datos son hipotéticos; E08 es una prueba matemática de frontera.
escenarios <- data.frame(escenario = sprintf("E%02d", 1:8),
                         n = c(10000, 10000, 10000, 10000, 10000, 10000, 100000, 10000),
                         x = c(0, 1, 5, 10, 50, 500, 5, 10000))
resultados <- do.call(rbind, lapply(seq_len(nrow(escenarios)), function(i) {
  cbind(escenario = escenarios$escenario[i],
        calcular_intervalos(escenarios$x[i], escenarios$n[i]))
}))

# Solo se convierten a porcentajes las cantidades que se presentan.
tabla <- resultados
tabla[4:ncol(tabla)] <- tabla[4:ncol(tabla)] * 100
dir.create("resultados", showWarnings = FALSE)
write.csv(tabla, "resultados/ejercicio_01.csv", row.names = FALSE)
salida <- capture.output({
  cat("Intervalos de confianza bilaterales del 95 % (porcentajes)\n")
  print(tabla, row.names = FALSE, digits = 8)
})
writeLines(salida, "resultados/ejercicio_01.txt")
cat(paste(salida, collapse = "\n"), "\n")

# Los cuatro primeros escenarios permiten observar el extremo negativo de Wald.
graficar <- function() {
  par(mar = c(5.5, 6, 4, 2) + 0.1)
  datos <- tabla[1:4, ]
  limites <- range(c(0, datos$cp_inferior, datos$cp_superior,
                     datos$wald_inferior, datos$wald_superior))
  plot(NA, xlim = limites + c(-1, 1) * diff(limites) * 0.05,
       ylim = c(0.5, 4.5), yaxt = "n", xlab = "Prevalencia e intervalos (%)",
       ylab = "", main = "Intervalos de confianza del 95 %",
       sub = "n = 10.000 individuos; datos hipotéticos")
  abline(v = 0, lty = 2, col = "grey50")
  axis(2, at = 4:1, labels = c("0 casos", "1 caso", "5 casos", "10 casos"), las = 1)
  for (i in seq_len(nrow(datos))) {
    y <- 5 - i
    segments(datos$cp_inferior[i], y + 0.12, datos$cp_superior[i], y + 0.12, col = "#165A9F", lwd = 2)
    segments(datos$wald_inferior[i], y - 0.12, datos$wald_superior[i], y - 0.12, col = "#B13D2B", lwd = 2)
    points(rep(datos$prevalencia[i], 2), c(y + 0.12, y - 0.12), pch = 19, col = c("#165A9F", "#B13D2B"))
  }
  legend("topright", legend = c("Clopper-Pearson", "Wald", "Prevalencia observada"),
         col = c("#165A9F", "#B13D2B", "black"), lty = c(1, 1, NA),
         pch = c(NA, NA, 19), lwd = 2, bg = "white", cex = 0.8)
}
png("resultados/ejercicio_01.png", width = 1200, height = 750, res = 130)
graficar()
invisible(dev.off())
pdf("resultados/ejercicio_01.pdf", width = 9, height = 5.7)
graficar()
invisible(dev.off())
