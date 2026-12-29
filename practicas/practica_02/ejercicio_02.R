# Ejecutar desde la raíz con Rscript practicas/practica_02/ejercicio_02.R
# Ejemplo hipotético independiente del ejercicio 1. El orden fija el signo de z.
observadas <- matrix(c(40, 60, 60, 40), nrow = 2, byrow = TRUE,
                     dimnames = list(c("20 m", "10 m"), c("Recibidos", "Perdidos")))
totales <- rowSums(observadas)
proporciones <- observadas[, "Recibidos"] / totales
combinada <- sum(observadas[, "Recibidos"]) / sum(totales)
error <- sqrt(combinada * (1 - combinada) * sum(1 / totales))
z <- (proporciones[1] - proporciones[2]) / error

# Bajo la hipótesis nula, cada fila comparte las mismas probabilidades.
esperadas <- outer(totales, c(Recibidos = combinada, Perdidos = 1 - combinada))
g2 <- 2 * sum(observadas * log(observadas / esperadas))
pearson <- chisq.test(observadas, correct = FALSE)
inversa <- observadas[2:1, ]
z_inversa <- (proporciones[2] - proporciones[1]) / error
g2_inversa <- 2 * sum(inversa * log(inversa / esperadas[2:1, ]))
stopifnot(isTRUE(all.equal(esperadas, pearson$expected)),
          isTRUE(all.equal(unname(z^2), unname(pearson$statistic))),
          z_inversa == -z, isTRUE(all.equal(g2, g2_inversa)))

salida <- capture.output({
  cat("Frecuencias observadas\n")
  print(observadas)
  cat("\nFrecuencias esperadas bajo H0\n")
  print(esperadas)
  cat(sprintf("\nProporción combinada = %.2f\n", combinada))
  cat(sprintf("Error estándar = %.5f (%.2f puntos porcentuales)\n", error, 100 * error))
  cat(sprintf("z = %.4f, z² = %.0f\n", z, z^2))
  cat(sprintf("X² de Pearson sin corrección = %.0f\n", pearson$statistic))
  cat(sprintf("G² = %.4f\n", g2))
  cat(sprintf("Orden inverso (10 m, 20 m)\nz = %.4f, G² = %.4f\n", z_inversa, g2_inversa))
})
writeLines(salida, "practicas/practica_02/resultados/ejercicio_02.txt")
writeLines(salida)
