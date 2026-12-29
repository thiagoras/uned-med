# Ajuste preliminar: ejecutar desde la raíz del repositorio.
# No modifica los datos generados por el script de simulación.
diretorio <- 'practicas/practica_02/resultados'
dados <- read.csv(file.path(diretorio, 'ejercicio_01_datos.csv'))

# Comprobar las columnas utilizadas y evitar exclusiones silenciosas.
stopifnot(all(c('distancia_m', 'Y') %in% names(dados)),
          is.numeric(dados$distancia_m), is.numeric(dados$Y),
          all(is.finite(dados$distancia_m)), all(dados$Y %in% c(0, 1)))

# La respuesta es la recepción (1); la única variable explicativa es la distancia.
modelo <- glm(Y ~ distancia_m, data = dados, family = binomial(link = 'logit'),
              na.action = na.fail)
probabilidades_ajustadas <- fitted(modelo)
stopifnot(isTRUE(modelo$converged),
          all(is.finite(probabilidades_ajustadas)),
          all(probabilidades_ajustadas >= 0 & probabilidades_ajustadas <= 1))

# La exponencial del intercepto son las odds en cero; la de la pendiente es la odds ratio.
coeficientes <- data.frame(
  termo = names(coef(modelo)),
  estimativa = unname(coef(modelo)),
  exp_estimativa = unname(exp(coef(modelo)))
)

# Las distancias ilustrativas están dentro del intervalo observado.
distancias <- c(2, 5, 10, 15, 20, 25, 29)
stopifnot(all(distancias >= min(dados$distancia_m)),
          all(distancias <= max(dados$distancia_m)))
recebimento <- as.numeric(predict(modelo, newdata = data.frame(distancia_m = distancias),
                                  type = 'response'))
# Esta fórmula conocida genera las probabilidades verdaderas de la simulación;
# no participa en el ajuste ni es una estimación a partir de los datos.
verdadeira <- plogis(3 - 0.08 * distancias - 0.004 * distancias^2)
stopifnot(all(is.finite(recebimento)), all(recebimento >= 0 & recebimento <= 1))
comparacao <- data.frame(distancia_m = distancias,
                         recebimento_estimado = recebimento,
                         perda_estimada = 1 - recebimento,
                         recebimento_verdadeiro_simulacao = verdadeira,
                         perda_verdadeira_simulacao = 1 - verdadeira)

write.csv(coeficientes, file.path(diretorio, 'ejercicio_01_modelo_lineal_coeficientes.csv'),
          row.names = FALSE)
write.csv(comparacao, file.path(diretorio, 'ejercicio_01_modelo_lineal_predicciones.csv'),
          row.names = FALSE)
resumo <- capture.output({
  cat('Modelo logístico lineal preliminar: Y ~ distancia_m\n')
  cat('Convergencia:', modelo$converged, '\n')
  cat('Rango de probabilidades ajustadas:', range(probabilidades_ajustadas), '\n\n')
  print(summary(modelo))
  cat('\nCoeficientes y exponenciales (intercepto: odds a 0 m; distancia: odds ratio):\n')
  print(coeficientes, row.names = FALSE, digits = 8)
  cat('\nComparación con probabilidades verdaderas de la simulación:\n')
  print(comparacao, row.names = FALSE, digits = 8)
})
resumo <- trimws(resumo, which = 'right')
writeLines(resumo, file.path(diretorio, 'ejercicio_01_modelo_lineal_resumen.txt'))
cat(paste(resumo, collapse = '\n'), '\n')
