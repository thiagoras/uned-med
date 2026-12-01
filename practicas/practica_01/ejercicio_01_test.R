# Ejecutar desde practicas/practica_01.
source("ejercicio_01.R")
r <- resultados
stopifnot(all(r$prevalencia >= 0 & r$prevalencia <= 1),
          all(r$cp_inferior >= 0 & r$cp_superior <= 1),
          all(r$cp_inferior <= r$cp_superior),
          all(r$wald_inferior <= r$wald_superior),
          all(r$cp_inferior <= r$prevalencia & r$prevalencia <= r$cp_superior),
          all(r$wald_inferior <= r$prevalencia & r$prevalencia <= r$wald_superior),
          all(r$wald_amplitud[c(1, 8)] == 0), r$wald_inferior[2] < 0,
          all(r$cp_amplitud[c(1, 8)] > 0), r$cp_superior[1] > 0,
          r$cp_inferior[8] < 1, all(r$wald_inferior[c(3, 7)] > 0),
          r$cp_amplitud[7] < r$cp_amplitud[3], r$prevalencia[7] == r$prevalencia[3] / 10)
referencia <- rbind(
 c(0,0,0.036882,0,0), c(0.01,0.000253,0.055704,-0.009599,0.029599),
 c(0.05,0.016237,0.116644,0.006185,0.093815),
 c(0.1,0.047964,0.183826,0.038051,0.161949),
 c(0.5,0.371331,0.658663,0.361757,0.638243),
 c(5,4.580994,5.445453,4.572836,5.427164),
 c(0.005,0.001624,0.011668,0.000617,0.009383),
 c(100,99.963118,100,100,100))
calculado <- as.matrix(r[, c("prevalencia", "cp_inferior", "cp_superior", "wald_inferior", "wald_superior")]) * 100
diferencia <- max(abs(calculado - referencia))
cat(sprintf("Diferencia absoluta máxima respecto a la referencia: %.10f puntos porcentuales\n", diferencia))
stopifnot(diferencia <= 0.000001)
invalidos <- list(list(x=0,n=0), list(x=0,n=-1), list(x=-1,n=10),
  list(x=11,n=10), list(x=0.5,n=10), list(x=1,n=10.5),
  list(x=NA,n=10), list(x=Inf,n=10), list(x=1,n=NA), list(x=1,n=Inf),
  list(x=1,n=10,nivel_confianza=0), list(x=1,n=10,nivel_confianza=1),
  list(x=1,n=10,nivel_confianza=NA), list(x=1,n=10,nivel_confianza=Inf))
for (entrada in invalidos) {
  fallo <- tryCatch({ do.call(calcular_intervalos, entrada); FALSE }, error = function(e) TRUE)
  stopifnot(fallo)
}
cat("Todas las comprobaciones han sido superadas; entradas inválidas rechazadas:", length(invalidos), "\n")
