# Registro de utilización de inteligencia artificial

- ChatGPT (GPT-6.2): propuesta metodológica, fundamentación estadística y criterios de diagnóstico, según lo comunicado por el usuario.
- OpenAI Codex: implementación, ejecución, resultados, redacción e integración con Quarto. Modelo comunicado al agente: GPT-6; nivel de esfuerzo no disponible.

## Prompt íntegro

````text
# Ejercicio 4: Selección del modelo de regresión lineal y análisis de residuos

Lee AGENTS.md y respeta la estructura actual del proyecto Quarto.

Conserva intactos los ejercicios 1, 2 y 3, incluidos sus scripts, resultados y registros de IA.

## 1. Código inicial proporcionado por el enunciado

```r
rm(list = ls())
library(car)
library(MASS)
data(birthwt)

modelo_completo <- lm(
  bwt ~ age + lwt + smoke + ptl + ht + ui,
  data = birthwt
)
```

El objetivo es seleccionar y justificar un modelo final de regresión lineal múltiple y realizar un análisis gráfico y numérico de sus residuos.

## 2. Exploración inicial

Utiliza exclusivamente R base, MASS y car.

Comprueba:

- Dimensiones del conjunto de datos.
- Tipos y unidades de las variables.
- Valores ausentes.
- Distribución de las variables relevantes.
- Codificación de smoke, ht y ui.
- Número de observaciones utilizadas efectivamente en el ajuste.

Consulta la documentación oficial mediante help("birthwt", package = "MASS").

Mantén las variables explicativas especificadas en el enunciado.

No incorpores low como predictor, puesto que se deriva directamente de bwt.

No incorpores otras variables, interacciones o transformaciones sin justificación explícita.

## 3. Modelo completo

Ajusta exactamente el modelo inicial.

Obtén:

- Fórmula.
- Coeficientes estimados.
- Errores estándar.
- Estadísticos t.
- Valores p.
- Intervalos de confianza del 95 %.
- R cuadrado.
- R cuadrado ajustado.
- Error estándar residual.
- Estadístico F global y sus grados de libertad.
- AIC y BIC.

## 4. Selección del modelo final

Utiliza eliminación hacia atrás mediante el criterio AIC:

```r
modelo_final <- MASS::stepAIC(
  modelo_completo,
  direction = "backward",
  trace = TRUE
)
```

Justifica esta estrategia porque el enunciado proporciona un modelo completo.

Explica el criterio:

$$
\operatorname{AIC}=2k-2\ln(\widehat{L})
$$

Conserva el recorrido real del procedimiento de selección.

No presupongas qué variables serán eliminadas.

Compara el modelo completo y el modelo seleccionado mediante:

- Número de parámetros.
- AIC.
- BIC.
- R cuadrado.
- R cuadrado ajustado.
- Error estándar residual.
- Contraste F para modelos anidados, si procede.

La comparación debe utilizar las mismas observaciones.

El criterio principal de selección será AIC. Los demás indicadores tendrán una función complementaria.

No elimines variables automáticamente por presentar un valor p superior a 0,05 después de la selección AIC.

No presentes el procedimiento como garantía de encontrar el verdadero modelo poblacional.

## 5. Interpretación del modelo final

Presenta la ecuación de regresión ajustada utilizando los coeficientes realmente obtenidos.

Interpreta todos los coeficientes retenidos:

- Dirección de la asociación.
- Magnitud en gramos.
- Unidades originales de las variables.
- Interpretación condicionada a las restantes variables del modelo.
- Incertidumbre mediante intervalos de confianza.

Recuerda que lwt se expresa en libras.

Distingue asociación estadística de causalidad.

No interpretes los valores p como probabilidades de que las hipótesis nulas sean verdaderas.

Advierte que los intervalos de confianza y valores p convencionales no incorporan automáticamente la incertidumbre del proceso de selección del modelo.

## 6. Diagnóstico gráfico de residuos

Genera una figura de cuatro paneles mediante plot.lm o funciones equivalentes de R base:

- Residuos frente a valores ajustados.
- Gráfico normal Q-Q.
- Scale-Location.
- Residuos frente a leverage con referencias a la distancia de Cook.

Utiliza títulos y etiquetas en español.

Identifica las observaciones destacadas mediante identificadores que permitan localizarlas en los datos originales.

Guarda la figura en PNG y PDF.

Inspecciona visualmente los gráficos y redacta una interpretación específica de los patrones realmente observados.

No afirmes que un supuesto se cumple únicamente porque se haya generado el gráfico correspondiente.

## 7. Diagnóstico numérico

### Normalidad

Aplica:

```r
shapiro.test(residuals(modelo_final))
```

Interpreta el resultado conjuntamente con el gráfico Q-Q.

### Homocedasticidad

Aplica:

```r
car::ncvTest(modelo_final)
```

Interpreta el contraste conjuntamente con los gráficos de residuos y Scale-Location.

### Multicolinealidad

Calcula:

```r
car::vif(modelo_final)
```

Si el modelo final contiene menos de dos términos explicativos, documenta que el cálculo no procede.

Interpreta los valores VIF sin convertir los umbrales habituales en reglas absolutas.

### Observaciones atípicas e influyentes

Calcula:

```r
rstudent(modelo_final)
hatvalues(modelo_final)
cooks.distance(modelo_final)
```

Utiliza como referencias exploratorias:

- Valor absoluto del residuo studentizado superior a 3.
- Leverage superior a 2k/n.
- Distancia de Cook superior a 4/n.

En estas referencias, k representa el número de coeficientes de regresión estimados, incluido el intercepto, y n el número efectivo de observaciones.

Presenta los identificadores y valores de las observaciones señaladas.

No elimines observaciones automáticamente.

Si existe alguna observación especialmente influyente, realiza un análisis de sensibilidad complementario, comparando el ajuste original con un ajuste sin dicha observación. Conserva el modelo original como referencia y justifica cualquier decisión.

### Independencia

Discute la independencia de los errores como supuesto relacionado con el diseño del estudio.

No apliques automáticamente Durbin-Watson a una ordenación arbitraria de las observaciones.

No afirmes que el supuesto de independencia queda demostrado con los datos disponibles.

## 8. Archivos

Crea o actualiza únicamente los archivos necesarios:

- practicas/practica_01/ejercicio_04.R
- practicas/practica_01/resultados/ejercicio_04.txt
- practicas/practica_01/resultados/ejercicio_04_coeficientes.csv
- practicas/practica_01/resultados/ejercicio_04_modelos.csv
- practicas/practica_01/resultados/ejercicio_04_diagnosticos.csv
- practicas/practica_01/resultados/ejercicio_04_influencia.csv
- practicas/practica_01/resultados/ejercicio_04.png
- practicas/practica_01/resultados/ejercicio_04.pdf
- practicas/practica_01/resultados/ejercicio_04_interpretacion.md
- practicas/practica_01/secciones/ejercicio_04.qmd
- practicas/practica_01/ia/ejercicio_04.md

Adapta los nombres o la cantidad de archivos si existe una razón técnica justificada.

## 9. Integración académica

Redacta la resolución en español académico.

Organiza la sección de Quarto de la siguiente forma:

1. Estrategia de selección.
2. Comparación de modelos.
3. Modelo final e interpretación.
4. Diagnóstico gráfico y numérico.
5. Conclusión y limitaciones.
6. Utilización de inteligencia artificial.

Incluye una tabla compacta de comparación de los modelos y otra con los coeficientes del modelo final.

Incluye la figura de diagnóstico con referencias cruzadas.

Incorpora los resultados previamente generados sin volver a ejecutar automáticamente el análisis durante cada compilación.

Procura mantener una extensión académica proporcionada al valor de dos puntos del ejercicio. Evita reproducir íntegramente las salidas de consola en el cuerpo del informe.

No inventes resultados, coeficientes, valores p ni interpretaciones gráficas.

## 10. Referencias

Utiliza como referencia para el conjunto de datos la documentación oficial de MASS.

Incluye referencias a los procedimientos utilizados mediante la documentación de R, MASS y car.

Distingue estas referencias externas del material docente de la UNED.

## 11. Registro de IA

Conserva íntegramente este prompt y el diálogo correspondiente en ia/ejercicio_04.md.

Identifica las contribuciones:

- ChatGPT (GPT-6.2): propuesta metodológica, fundamentación estadística y criterios de diagnóstico.
- OpenAI Codex: implementación, ejecución, obtención de resultados, redacción e integración en Quarto.

Identifica el modelo y el nivel de esfuerzo de Codex cuando estén disponibles.

No atribuyas al estudiante comprobaciones que no haya realizado.

## 12. Validación

Ejecuta el script R.

Comprueba:

- Número de observaciones utilizado.
- Coherencia de los coeficientes.
- Recorrido real de selección.
- Comparabilidad de los modelos.
- Valores de diagnóstico.
- Correspondencia entre los resultados numéricos y la interpretación.
- Legibilidad de los gráficos.
- Compilación correcta del informe Quarto en PDF y HTML.
- Integridad de los ejercicios anteriores.
- Ausencia de errores mediante git diff --check.

Presenta un resumen con:

- Modelo completo.
- Variables eliminadas y orden de eliminación.
- Modelo final.
- Comparación de AIC y R cuadrado ajustado.
- Coeficientes finales.
- Resultados de los contrastes.
- Observaciones potencialmente influyentes.
- Limitaciones detectadas.
- Archivos generados.

No resuelvas los ejercicios 5 y 6.

No realices commit ni push automáticamente.

La resolución quedará pendiente de revisión académica y estadística.
````

## Diálogo y decisiones

> Vou examinar o código existente, a documentação do conjunto de dados e o ambiente R. Também registrarei os hashes dos exercícios anteriores antes de executar a seleção e os diagnósticos.

> A seleção eliminou `age` e depois `ptl`; o modelo final reteve `lwt`, `smoke`, `ht` e `ui`. O cálculo numérico terminou, mas a geração da figura falhou porque `plot.lm` duplicou o argumento de rótulo; vou corrigir a apresentação e executar novamente o script completo.

> O modelo usa 189 observações; Shapiro–Wilk e o teste de variância não constante não indicaram desvios com esses testes, embora isso não prove os pressupostos. A observação 11 tem o maior Cook; sem ela, o coeficiente de hipertensão muda cerca de 120 g, justificando relatar a análise de sensibilidade.

Se consultó `help("birthwt", package = "MASS")`. La implementación emplea gráficos equivalentes de R base con etiquetas en español tras corregir el error de argumentos duplicados de `plot.lm`. Se añadió el contorno exploratorio 4/n para que la referencia sea visible. Se ejecutó `Rscript ejercicio_04.R` desde la práctica; el TXT conserva el recorrido, resúmenes y sensibilidad. Los avisos del entorno «Failed to create stream fd» no impidieron la ejecución. Los resultados son comprobaciones de Codex; la revisión académica y estadística del estudiante queda pendiente.

Los gráficos finales se inspeccionaron visualmente. Las compilaciones `XDG_CACHE_HOME=/tmp/uned-quarto-cache quarto render practicas/practica_01/practica_01.qmd --to html` y `quarto render practicas/practica_01/practica_01.qmd --to pdf` finalizaron correctamente. Los hashes SHA-256 de scripts, secciones, resultados y registros de los ejercicios 1–3 se conservaron y `git diff --check` no informó errores.

## Respuesta final de Codex

El modelo completo `bwt ~ age + lwt + smoke + ptl + ht + ui` utiliza 189 observaciones. La selección AIC eliminó `age` y después `ptl`; el modelo final retuvo `lwt`, `smoke`, `ht` y `ui`. El AIC pasó de 3006,35 a 3002,97 y el R² ajustado de 0,1497 a 0,1561. Los coeficientes finales fueron 2577,10; 4,506; −242,11; −649,10 y −549,88, respectivamente.

El contraste F anidado dio p = 0,7389; Shapiro–Wilk p = 0,8452 y NCV p = 0,2483. El mayor Cook corresponde a la observación 11 (0,1027); al excluirla, el coeficiente de hipertensión pasó de −649,10 a −529,53 g. La selección introduce incertidumbre adicional y no permite inferir causalidad; la independencia no quedó demostrada. Se generaron los resultados, gráficos, interpretación, sección y registro solicitados. Se ejecutó el script, se inspeccionó la figura, se compilaron HTML y PDF y se verificaron los archivos anteriores y `git diff --check`. Queda pendiente la revisión académica y estadística. No se realizaron commit ni push.

## Nota de revisión académica y editorial global

Las contribuciones de ChatGPT (GPT-6.2) son las comunicadas por el usuario en el prompt original; Codex implementó o redactó y validó según lo documentado arriba. Las transcripciones originales de las consultas a ChatGPT no están incluidas en este registro y quedan pendientes de incorporación. El estudiante proporcionó los requisitos y debe realizar la revisión académica y estadística; no se le atribuyen comprobaciones aún no documentadas. En la revisión global, Codex editó la presentación sin regenerar los resultados. Se conservan íntegros los mensajes registrados anteriormente.
