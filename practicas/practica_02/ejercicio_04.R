# Ejercicio 4 de la práctica 2: paradoja de Monty Hall (logística vs. LDA).
# Ejecutar desde la raíz: Rscript practicas/practica_02/ejercicio_04.R

# --- INICIO CODIGO ---
library(MASS)
set.seed(20261229)
n <- 30000L
# 1. Simulación vectorizada de las reglas clásicas de Monty Hall
premio <- sample(1:3, n, replace = TRUE)
eleccion_inicial <- sample(1:3, n, replace = TRUE)
puerta_abierta <- integer(n)
acierto <- eleccion_inicial == premio
# Si falla, solo queda una puerta vacía; si acierta, abre una al azar.
puerta_abierta[!acierto] <- 6L - premio[!acierto] -
  eleccion_inicial[!acierto]
desp <- sample(c(1L, 2L), sum(acierto), replace = TRUE)
puerta_abierta[acierto] <- ((premio[acierto] - 1L + desp) %% 3L) + 1L

# X: 0 = mantener, 1 = cambiar (prob. 0,5); Y: 0 = derrota, 1 = victoria
X <- rbinom(n, size = 1L, prob = 0.5)
eleccion_final <- ifelse(X == 1L, 6L - eleccion_inicial - puerta_abierta,
                         eleccion_inicial)
Y <- as.integer(eleccion_final == premio)
datos <- data.frame(premio, eleccion_inicial, puerta_abierta,
                    X, eleccion_final, Y)

# Comprobación estricta de las reglas del juego y codificación
stopifnot(
  nrow(datos) == n, all(premio %in% 1:3), all(eleccion_inicial %in% 1:3),
  all(puerta_abierta %in% 1:3), all(eleccion_final %in% 1:3),
  all(puerta_abierta != eleccion_inicial), all(puerta_abierta != premio),
  all(eleccion_final != puerta_abierta),
  all(eleccion_final[X == 0L] == eleccion_inicial[X == 0L]),
  all(eleccion_final[X == 1L] != eleccion_inicial[X == 1L]),
  all(X %in% c(0L, 1L)), all(Y %in% c(0L, 1L))
)

# 2. Ajuste de los modelos usando únicamente X como predictora
avisos_log <- character()
mod_log <- withCallingHandlers(
  glm(Y ~ X, data = datos, family = binomial("logit"), na.action = na.fail),
  warning = function(w) {
    avisos_log <<- c(avisos_log, conditionMessage(w))
    invokeRestart("muffleWarning")
  }
)
stopifnot(isTRUE(mod_log$converged))
mod_lda <- lda(Y ~ X, data = datos)

# 3. Probabilidades estimadas y clasificación aparente
nuevos <- data.frame(X = c(0L, 1L))
p_log <- as.numeric(predict(mod_log, newdata = nuevos, type = "response"))
p_lda <- as.numeric(predict(mod_lda, newdata = nuevos)$posterior[, "1"])
clase_log <- as.integer(fitted(mod_log) >= 0.5)
clase_lda <- as.integer(as.character(predict(mod_lda)$class))
matriz_log <- table(Observado = Y, Predicho = clase_log)
matriz_lda <- table(Observado = Y, Predicho = clase_lda)
exactitud_log <- mean(clase_log == Y)
exactitud_lda <- mean(clase_lda == Y)
# --- FIN CODIGO ---

# Resúmenes descriptivos por estrategia
rondas <- c(sum(X == 0L), sum(X == 1L))
victorias <- c(sum(Y[X == 0L]), sum(Y[X == 1L]))
derrotas <- rondas - victorias
prop_victorias <- victorias / rondas
prob_teorica <- c(1 / 3, 2 / 3)

descriptivo <- data.frame(
  estrategia = c("Mantener", "Cambiar"),
  X = c(0L, 1L),
  rondas = rondas,
  victorias = victorias,
  derrotas = derrotas,
  proporcion_victorias = prop_victorias,
  prob_teorica = prob_teorica
)

comparacion <- data.frame(
  estrategia = c("Mantener", "Cambiar"),
  X = c(0L, 1L),
  prob_teorica = prob_teorica,
  prob_observada = prop_victorias,
  prob_logistica = p_log,
  prob_lda = p_lda
)

# Comprobaciones adicionales de saturación logística
stopifnot(
  all(is.finite(p_log)), all(p_log >= 0 & p_log <= 1),
  all(is.finite(p_lda)), all(p_lda >= 0 & p_lda <= 1),
  isTRUE(all.equal(p_log, prop_victorias, tolerance = 1e-12))
)

# Estadísticos de apoyo para la interpretación
coef_log <- summary(mod_log)$coefficients
or_hat <- unname(exp(coef(mod_log)["X"]))
ic_or <- unname(exp(confint.default(mod_log)["X", ]))
rr_obs <- prop_victorias[2] / prop_victorias[1]
var_x_y0 <- var(X[Y == 0L])
var_x_y1 <- var(X[Y == 1L])
# Límite asintótico de la pendiente LDA para X ~ Bernoulli:
# mu_0 = 1/3, mu_1 = 2/3, var común = 2/9 => pendiente = (1/3)/(2/9) = 1,5
pendiente_lda_teo <- (1 / 3) / (2 / 9)
p_lda_teo <- plogis(c(-0.5 * pendiente_lda_teo, 0.5 * pendiente_lda_teo))

# Guardar datos y resúmenes en resultados/
directorio <- "practicas/practica_02/resultados"
dir.create(directorio, recursive = TRUE, showWarnings = FALSE)
write.csv(datos, file.path(directorio, "ejercicio_04_datos.csv"),
          row.names = FALSE)
write.csv(descriptivo,
          file.path(directorio, "ejercicio_04_descriptivo.csv"),
          row.names = FALSE)
write.csv(comparacion,
          file.path(directorio, "ejercicio_04_comparacion.csv"),
          row.names = FALSE)

salida <- capture.output({
  cat("Ejercicio 4: paradoja de Monty Hall (logística vs. LDA)\n")
  cat("Semilla: 20261229\n")
  cat("Rondas simuladas:", n, "\n")
  cat("Verificaciones de reglas y codificación: superadas\n\n")

  cat("Resumen descriptivo por estrategia:\n")
  print(descriptivo, row.names = FALSE, digits = 8)
  cat(sprintf(
    "\nTotal: %d victorias (%.6f), %d derrotas (%.6f)\n",
    sum(Y), mean(Y), sum(Y == 0L), mean(Y == 0L)
  ))
  cat(sprintf("Razón de probabilidades observada (cambiar/mantener): %.6f\n",
              rr_obs))
  cat("Referencia teórica razón de probabilidades: 2.000000\n\n")

  cat("Regresión logística: Y ~ X (binomial, enlace logit)\n")
  cat("Convergencia:", mod_log$converged, "\n")
  cat("Avisos:", if (length(avisos_log)) paste(avisos_log, collapse = " | ")
      else "ninguno", "\n\n")
  print(coef_log, digits = 8)
  cat(sprintf("\nIntercepto teórico = -ln(2) = %.8f\n", -log(2)))
  cat(sprintf("Coeficiente X teórico = ln(4) = %.8f\n", log(4)))
  cat(sprintf("OR estimada (cambiar vs. mantener) = %.8f\n", or_hat))
  cat(sprintf("IC 95%% Wald para OR = [%.8f, %.8f]\n", ic_or[1], ic_or[2]))
  cat("OR teórica = 4.00000000\n")
  cat(sprintf("Probabilidades estimadas logística: X=0 %.8f | X=1 %.8f\n\n",
              p_log[1], p_log[2]))

  cat("Análisis discriminante lineal (MASS::lda): Y ~ X\n")
  cat("Probabilidades a priori (empíricas):\n")
  print(mod_lda$prior, digits = 8)
  cat("\nMedias de X por grupo Y:\n")
  print(mod_lda$means, digits = 8)
  cat(sprintf("\nVarianzas muestrales de X: Y=0 -> %.8f | Y=1 -> %.8f\n",
              var_x_y0, var_x_y1))
  cat(sprintf(
    "Varianza teórica intragrupo (Bernoulli 1/3 o 2/3): %.8f\n", 2 / 9
  ))
  cat("Probabilidades posteriores estimadas LDA:\n")
  print(predict(mod_lda, newdata = nuevos)$posterior, digits = 8)
  cat(sprintf(
    "Límite asintótico LDA (pendiente %.4f): X=0 %.8f | X=1 %.8f\n\n",
    pendiente_lda_teo, p_lda_teo[1], p_lda_teo[2]
  ))

  cat("Tabla comparativa de probabilidades de victoria:\n")
  print(comparacion, row.names = FALSE, digits = 8)
  cat("\nMatriz de clasificación aparente (logística, umbral 0,5):\n")
  print(matriz_log)
  cat(sprintf("Exactitud aparente logística: %.8f\n", exactitud_log))
  cat("\nMatriz de clasificación aparente (LDA):\n")
  print(matriz_lda)
  cat(sprintf("Exactitud aparente LDA: %.8f\n", exactitud_lda))
})
salida <- trimws(salida, which = "right")
writeLines(salida, file.path(directorio, "ejercicio_04_resumen.txt"))
cat(paste(salida, collapse = "\n"), "\n")
