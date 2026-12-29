# Simulación de paquetes Wi-Fi para el ejercicio 1 de la práctica 2.
# Ejecutar desde la raíz del repositorio: Rscript practicas/practica_02/ejercicio_01_simulacion.R

# La semilla permite reproducir las mismas distancias y los mismos resultados.
set.seed(20261229)
n <- 30000

# Cada distancia se genera de forma uniforme entre 1 y 30 metros.
distancia_m <- runif(n, min = 1, max = 30)

# El logit es cuadrático; su derivada -0,08 - 0,008 * distancia es
# negativa en todo el intervalo, por lo que la probabilidad disminuye.
logit_p <- 3 - 0.08 * distancia_m - 0.004 * distancia_m^2
probabilidad <- plogis(logit_p)

# Cada paquete se simula de forma independiente condicionada a su distancia.
# Es una simplificación: en una red real pueden existir dependencias entre paquetes.
Y <- rbinom(n, size = 1, prob = probabilidad)
datos <- data.frame(distancia_m = distancia_m, probabilidad = probabilidad, Y = Y)

# Comprobaciones de rango, valores binarios y orden de la probabilidad.
orden <- order(distancia_m)
stopifnot(nrow(datos) == n, all(is.finite(probabilidad)),
          all(probabilidad >= 0 & probabilidad <= 1),
          all(Y %in% c(0L, 1L)),
          all(diff(probabilidad[orden]) <= 0))

# Las seis franjas incluyen 1 y 30; los límites interiores pertenecen
# a la franja situada a su izquierda.
franja <- cut(distancia_m, breaks = c(1, 5, 10, 15, 20, 25, 30),
             include.lowest = TRUE, right = TRUE)
resumen <- do.call(rbind, lapply(levels(franja), function(intervalo) {
  y_franja <- Y[franja == intervalo]
  data.frame(distancia_m = intervalo, paquetes = length(y_franja),
             proporcion_recibidos = mean(y_franja),
             proporcion_perdidos = 1 - mean(y_franja))
}))

# Guardar los datos y los resúmenes sin ajustar ningún modelo.
directorio <- 'practicas/practica_02/resultados'
dir.create(directorio, recursive = TRUE, showWarnings = FALSE)
write.csv(datos, file.path(directorio, 'ejercicio_01_datos.csv'), row.names = FALSE)
write.csv(resumen, file.path(directorio, 'ejercicio_01_resumen_distancia.csv'), row.names = FALSE)
resumen_texto <- capture.output({
  cat('Semilla: 20261229\nNúmero de paquetes:', n, '\n\n')
  cat('Primeras seis filas:\n')
  print(head(datos), row.names = FALSE, digits = 8)
  cat('\nProporción recibida:', mean(Y), '\n')
  cat('Proporción perdida: ', mean(Y == 0), '\n')
  cat('\nResumen por distancia (metros):\n')
  print(resumen, row.names = FALSE, digits = 8)
  cat('\nRango de probabilidades de generación en las distancias simuladas:', range(probabilidad), '\n')
  cat('Valores observados de Y:', sort(unique(Y)), '\n')
  cat('Comprobaciones de rango, valores binarios y monotonía: superadas.\n')
})
resumen_texto <- trimws(resumen_texto, which = 'right')
writeLines(resumen_texto, file.path(directorio, 'ejercicio_01_resumen.txt'))
cat(paste(resumen_texto, collapse = '\n'), '\n')
