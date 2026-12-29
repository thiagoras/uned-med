# Ejecutar desde la raíz: Rscript practicas/practica_02/ejercicio_03.R
# Ejemplo numérico construido, independiente de las simulaciones anteriores.
# Cada fila agrega minutos independientes con la misma tasa de envío de paquetes.
datos <- data.frame(
  lejos = c(0, 0, 1, 1),
  congestion_alta = c(0, 1, 0, 1),
  minutos = c(90, 10, 10, 90),
  perdidos = c(90, 30, 20, 540)
)
datos$tasa <- datos$perdidos / datos$minutos
crudo <- glm(perdidos ~ lejos + offset(log(minutos)),
             family = poisson(link = "log"), data = datos)
ajustado <- glm(perdidos ~ lejos + congestion_alta + offset(log(minutos)),
                family = poisson(link = "log"), data = datos)
razones <- c(cruda = unname(exp(coef(crudo)["lejos"])),
             ajustada = unname(exp(coef(ajustado)["lejos"])))
stopifnot(crudo$converged, ajustado$converged,
          isTRUE(all.equal(razones[["cruda"]], 14 / 3, tolerance = 1e-7)),
          isTRUE(all.equal(razones[["ajustada"]], 2, tolerance = 1e-7)))
salida <- capture.output({
  cat("Ejemplo construido de confusión en regresión de Poisson\n")
  print(datos, row.names = FALSE)
  cat("\nTasas agregadas por distancia:\n")
  totales <- aggregate(cbind(perdidos, minutos) ~ lejos, datos, sum)
  totales$tasa <- totales$perdidos / totales$minutos
  print(totales, row.names = FALSE)
  cat("\nRazones de tasas:\n")
  print(razones)
  cat("\nCoeficientes del modelo ajustado:\n")
  print(coef(ajustado))
  cat("\nDatos ilustrativos construidos; sin inferencia sobre una red real.\n")
})
salida <- trimws(salida, which = "right")
write.csv(datos, "practicas/practica_02/resultados/ejercicio_03_datos.csv",
          row.names = FALSE)
writeLines(salida, "practicas/practica_02/resultados/ejercicio_03.txt")
cat(paste(salida, collapse = "\n"), "\n")
