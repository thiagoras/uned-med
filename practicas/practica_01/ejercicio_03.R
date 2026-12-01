# Ejemplo determinista de invarianza de la curva ROC.
puntuaciones <- c(0.10, 0.30, 0.40, 0.45, 0.60,
                  0.65, 0.70, 0.80, 0.85, 0.90)
clases <- c(0, 0, 1, 0, 1, 0, 1, 1, 0, 1)
transformaciones <- list(Original = identity, Cuadrática = function(s) s^2,
                         Exponencial = exp, Logarítmica = log, Logística = plogis)

# Cada umbral incluye todos los empates; Inf aporta el punto (0, 0).
calcular_roc <- function(puntuaciones, clases) {
  stopifnot(length(puntuaciones) == length(clases), all(is.finite(puntuaciones)),
            all(clases %in% c(0, 1)), any(clases == 0), any(clases == 1))
  umbrales <- c(Inf, sort(unique(puntuaciones), decreasing = TRUE))
  data.frame(umbral = umbrales,
             FPR = vapply(umbrales, function(t) mean(puntuaciones[clases == 0] >= t), numeric(1)),
             TPR = vapply(umbrales, function(t) mean(puntuaciones[clases == 1] >= t), numeric(1)))
}
auc_trapecios <- function(roc) {
  sum(diff(roc$FPR) * (head(roc$TPR, -1) + tail(roc$TPR, -1)) / 2)
}
comprobar <- function(puntuaciones, clases) {
  curvas <- lapply(transformaciones, function(g) calcular_roc(g(puntuaciones), clases))
  original <- curvas[[1]]
  for (i in seq_along(transformaciones)) {
    transformadas <- transformaciones[[i]](puntuaciones)
    stopifnot(isTRUE(all.equal(rank(puntuaciones, ties.method = "min"),
                               rank(transformadas, ties.method = "min"))),
              isTRUE(all.equal(original[c("FPR", "TPR")], curvas[[i]][c("FPR", "TPR")])),
              isTRUE(all.equal(auc_trapecios(original), auc_trapecios(curvas[[i]]))))
  }
  curvas
}
curvas <- comprobar(puntuaciones, clases)
# Dos clases comparten puntuación: el empate debe incorporarse en un único salto.
prueba_empates <- comprobar(c(0.1, 0.4, 0.4, 0.8), c(0, 0, 1, 1))
stopifnot(nrow(prueba_empates[[1]]) == 4L,
          isTRUE(all.equal(prueba_empates[[1]]$FPR, c(0, 0, 0.5, 1))),
          isTRUE(all.equal(prueba_empates[[1]]$TPR, c(0, 0.5, 1, 1))),
          isTRUE(all.equal(auc_trapecios(prueba_empates[[1]]), 0.875)))
stopifnot(identical(puntuaciones >= 0.5, puntuaciones^2 >= 0.25))
auc <- auc_trapecios(curvas[[1]])
resultados <- do.call(rbind, lapply(names(curvas), function(nombre) {
  cbind(transformacion = nombre, curvas[[nombre]], AUC = auc_trapecios(curvas[[nombre]]))
}))
row.names(resultados) <- NULL
write.csv(resultados, "resultados/ejercicio_03.csv", row.names = FALSE, fileEncoding = "UTF-8")
salida <- capture.output({
  cat("Ejemplo determinista; regla trapezoidal.\n")
  cat("Orden, coordenadas y AUC coinciden para las cinco puntuaciones.\n")
  cat("Caso adicional con empates entre clases: comprobaciones superadas.\n")
  cat("Clasificaciones para t = 0,5 y g(t) = 0,25: idénticas.\n")
  cat(sprintf("AUC = %.4f\n\n", auc))
  print(resultados, row.names = FALSE, digits = 7)
})
writeLines(salida, "resultados/ejercicio_03.txt", useBytes = TRUE)
cat(paste(salida, collapse = "\n"), "\n")

# Se usan marcas en posiciones idénticas y líneas de distinta anchura.
graficar <- function() {
  par(mfrow = c(1, 2), mar = c(4.8, 4.8, 4, 1.2) + 0.1)
  plot(NA, xlim = c(0, 1), ylim = c(-0.5, 1.5), axes = FALSE, xlab = "", ylab = "",
       main = "A. Conservación del orden")
  segments(0, 1, 1, 1); segments(0, 0, 1, 0)
  axis(3, at = seq(0, 1, 0.2), pos = 1, cex.axis = 0.8)
  axis(1, at = seq(0, 1, 0.2), pos = 0, cex.axis = 0.8)
  cols <- ifelse(clases == 1, "#b33c2e", "#165a9c")
  segments(puntuaciones, 1, puntuaciones^2, 0, col = adjustcolor(cols, alpha.f = 0.65), lwd = 1.5)
  points(puntuaciones, rep(1, length(clases)), pch = 19, col = cols)
  points(puntuaciones^2, rep(0, length(clases)), pch = 19, col = cols)
  segments(0.5, 0.9, 0.5, 1.1, lwd = 2, lty = 2)
  segments(0.25, -0.1, 0.25, 0.1, lwd = 2, lty = 2)
  text(0.5, 1.25, "t = 0,5", cex = 0.8)
  text(0.25, -0.3, "g(t) = 0,25", cex = 0.8)
  text(0.25, 1.42, "Puntuaciones originales", cex = 0.85)
  mtext("Puntuaciones al cuadrado", side = 1, line = 2.5, cex = 0.85)
  legend("topright", inset = c(0, -0.03), legend = c("Clase 0", "Clase 1"), col = c("#165a9c", "#b33c2e"), pch = 19, cex = 0.75, bty = "n")
  plot(NA, xlim = c(0, 1), ylim = c(0, 1), asp = 1, xlab = "Tasa de falsos positivos", ylab = "Tasa de verdaderos positivos", main = "B. Curvas ROC coincidentes")
  abline(0, 1, col = "grey65", lty = 2)
  c0 <- curvas[[1]]
  lines(c0$FPR, c0$TPR, type = "s", lwd = 4, col = "#165a9c")
  lines(c0$FPR, c0$TPR, type = "s", lwd = 2, col = "#e58e24", lty = 2)
  # Cada conjunto de símbolos está en las coordenadas calculadas, sin desplazamiento.
  simbolos <- c(1, 2, 3, 4, 5)
  for (i in seq_along(curvas)) points(curvas[[i]]$FPR, curvas[[i]]$TPR, pch = simbolos[i], cex = 0.8 + (5-i)*0.12, col = "#222222")
  legend("bottomright", legend = c(names(curvas), sprintf("AUC = %.2f", auc)),
         pch = c(simbolos, NA), cex = 0.68, bg = "white", inset = 0.01)
}
png("resultados/ejercicio_03.png", width = 1800, height = 850, res = 150)
graficar()
invisible(dev.off())
pdf("resultados/ejercicio_03.pdf", width = 12, height = 5.7)
graficar()
invisible(dev.off())
