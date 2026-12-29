# Ejercicio 6 de la práctica 2: tamaño de muestra para dos proporciones.
# Ejecutar desde la raíz: Rscript practicas/practica_02/ejercicio_06.R
# Los valores 0,40 y 0,60 son hipótesis de planificación, no datos reales.

# --- INICIO CODIGO ---
# Parámetros de planificación (dos grupos independientes, igual tamaño)
# Proporción hipotética con reducción del estrés en cada grupo:
p_comparacion <- 0.40   # grupo de comparación
p_lectura <- 0.60       # grupo de lectura
alfa <- 0.05            # nivel de significación (contraste bilateral)
potencia <- 0.80
perdidas <- 0.10        # pérdidas previstas (hipótesis de planificación)

stopifnot(all(c(p_comparacion, p_lectura) > 0),
          all(c(p_comparacion, p_lectura) < 1),
          p_comparacion != p_lectura,
          alfa > 0, alfa < 1, potencia > alfa, potencia < 1,
          perdidas >= 0, perdidas < 1)

# 1. Tamaño por grupo con datos completos (aproximación normal)
calculo <- power.prop.test(p1 = p_comparacion, p2 = p_lectura,
                           sig.level = alfa, power = potencia,
                           alternative = "two.sided")
n_exacto <- calculo$n
n_grupo <- ceiling(n_exacto)
n_total <- 2 * n_grupo

# 2. Potencia efectiva tras redondear (y con un participante menos)
potencia_redondeada <- power.prop.test(n = n_grupo, p1 = p_comparacion,
                                       p2 = p_lectura, sig.level = alfa,
                                       alternative = "two.sided")$power
potencia_menos_uno <- power.prop.test(n = n_grupo - 1, p1 = p_comparacion,
                                      p2 = p_lectura, sig.level = alfa,
                                      alternative = "two.sided")$power

# 3. Reclutamiento con pérdidas: reclutados * (1 - pérdidas) >= n_grupo
reclutar_grupo <- ceiling(n_grupo / (1 - perdidas))
reclutar_total <- 2 * reclutar_grupo
completos_esperados <- reclutar_grupo * (1 - perdidas)
# Odds ratio implícita en las proporciones de planificación
or_planificada <- (p_lectura / (1 - p_lectura)) /
  (p_comparacion / (1 - p_comparacion))

stopifnot(isTRUE(all.equal(n_exacto, 96.92364, tolerance = 1e-6)),
          n_grupo == 97, n_total == 194,
          potencia_redondeada >= potencia, potencia_menos_uno < potencia,
          reclutar_grupo == 108, reclutar_total == 216,
          completos_esperados >= n_grupo,
          isTRUE(all.equal(or_planificada, 2.25)))
# --- FIN CODIGO ---

directorio <- "practicas/practica_02/resultados"
dir.create(directorio, recursive = TRUE, showWarnings = FALSE)
salida <- capture.output({
  cat("Ejercicio 6: tamaño de muestra para comparar dos proporciones\n")
  cat("Valores hipotéticos de planificación; no proceden de datos reales.\n\n")
  cat(sprintf("p comparación = %.2f | p lectura = %.2f | diferencia = %.2f\n",
              p_comparacion, p_lectura, p_lectura - p_comparacion))
  cat(sprintf("OR planificada (lectura vs. comparación) = %.4f\n", or_planificada))
  cat(sprintf("alfa = %.2f (bilateral) | potencia objetivo = %.2f\n\n",
              alfa, potencia))
  print(calculo)
  cat(sprintf("\nn exacto por grupo = %.5f\n", n_exacto))
  cat(sprintf("n por grupo redondeado = %d | total con datos completos = %d\n",
              n_grupo, n_total))
  cat(sprintf("Potencia con n = %d por grupo: %.5f\n", n_grupo,
              potencia_redondeada))
  cat(sprintf("Potencia con n = %d por grupo: %.5f (inferior al objetivo)\n",
              n_grupo - 1L, potencia_menos_uno))
  cat(sprintf("\nPérdidas previstas = %.0f %%\n", 100 * perdidas))
  cat(sprintf("Reclutar por grupo = ceiling(%d / %.2f) = %d | total = %d\n",
              n_grupo, 1 - perdidas, reclutar_grupo, reclutar_total))
  cat(sprintf("Completos esperados por grupo = %.1f (>= %d)\n",
              completos_esperados, n_grupo))
  cat("Verificaciones de entradas, redondeo y potencia: superadas\n")
})
salida <- trimws(salida, which = "right")
writeLines(salida, file.path(directorio, "ejercicio_06.txt"))
cat(paste(salida, collapse = "\n"), "\n")
