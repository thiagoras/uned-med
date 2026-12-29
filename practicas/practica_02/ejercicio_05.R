# Ejemplo construido de paradoja de Simpson. Ejecutar desde la raíz.
library(MASS)
tabla <- data.frame(metodo = c(0,1,0,1), congestion = c(0,0,1,1),
                    recibidos = c(72,9,1,27), perdidos = c(18,1,9,63))
datos <- do.call(rbind, lapply(seq_len(nrow(tabla)), function(i) {
  r <- tabla[i, ]
  data.frame(metodo = r$metodo, congestion = r$congestion,
             Y = c(rep(1L, r$recibidos), rep(0L, r$perdidos)))
}))
agregado <- aggregate(cbind(recibidos, perdidos) ~ metodo, tabla, sum)
tabla$proporcion <- tabla$recibidos / (tabla$recibidos + tabla$perdidos)
agregado$proporcion <- agregado$recibidos / (agregado$recibidos + agregado$perdidos)
# La logística aditiva estima una asociación común en escala de odds.

crudo <- glm(Y ~ metodo, data = datos, family = binomial())
ajustado <- glm(Y ~ metodo + congestion, data = datos, family = binomial())
lda_cruda <- MASS::lda(Y ~ metodo, data = datos)
lda <- MASS::lda(Y ~ metodo + congestion, data = datos)
combinaciones <- expand.grid(metodo = 0:1, congestion = 0:1)
comparacion <- cbind(combinaciones,
  logistica = predict(ajustado, combinaciones, type = 'response'),
  lda = predict(lda, combinaciones)$posterior[, '1'])
stopifnot(all(tabla$proporcion[c(2,4)] > tabla$proporcion[c(1,3)]),
          agregado$proporcion[2] < agregado$proporcion[1],
          crudo$converged, ajustado$converged)
salida <- capture.output({
  print(tabla); print(agregado)
  cat('\nLogística sin ajustar:\n'); print(coef(summary(crudo)))
  cat('\nLogística ajustada:\n'); print(coef(summary(ajustado)))
  cat('\nOR cruda y ajustada:\n'); print(exp(c(cruda=coef(crudo)['metodo'], ajustada=coef(ajustado)['metodo'])))
  cat('\nOR por estrato:\n'); print(with(tabla, (recibidos[c(2,4)]/perdidos[c(2,4)])/(recibidos[c(1,3)]/perdidos[c(1,3)])))
  cat('\nIC 95% Wald OR ajustada:\n'); print(exp(confint.default(ajustado)['metodo', ]))
  cat('\nLDA sin ajustar:\n'); print(lda_cruda$scaling); print(predict(lda_cruda, data.frame(metodo=0:1))$posterior)
  cat('\nLDA ajustada coeficientes:\n'); print(lda$scaling)
  cat('\nLDA probabilidades a priori:\n'); print(lda$prior)
  cat('\nProbabilidades previstas:\n'); print(comparacion)
})
writeLines(trimws(salida, which='right'), 'practicas/practica_02/resultados/ejercicio_05.txt')
writeLines(salida)
