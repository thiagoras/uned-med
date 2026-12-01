# Interpretación de la simulación

La varianza empírica de r depende de la correlación poblacional: con n = 5 pasa de 0,25312 para rho = 0 a 0,00146 para rho = 0,99. La aproximación de primer orden también disminuye hacia los extremos, aunque para n = 5 y rho = 0,99 (0,0000792) subestima considerablemente la varianza observada.

La transformación reduce esta dependencia: para n = 5, las varianzas empíricas de z en esos dos escenarios son 0,47838 y 0,40070, frente a 1/(n-3) = 0,5. La diferencia relativa respecto de Fisher oscila entre el 4,3 % y el 19,9 % en los seis escenarios con n = 5. Para n = 500 oscila entre el 0,68 % y el 1,49 %. En general, las aproximaciones mejoran con n, aunque las diferencias no tienen por qué disminuir de forma monótona en cada escenario.

Las varianzas empíricas tienen error de Monte Carlo por emplear un número finito de repeticiones; las pequeñas diferencias residuales no deben atribuirse necesariamente a un defecto de la aproximación. Las 300.000 simulaciones produjeron pares finitos. Estos resultados ilustran la estabilización aproximada bajo el modelo normal bivariado; no prueban una igualdad exacta ni su validez para otras distribuciones.
