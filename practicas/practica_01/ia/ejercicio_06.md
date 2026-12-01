# Registro de utilización de inteligencia artificial

- ChatGPT (GPT-6.2): selección del diseño, fundamentación metodológica y matemática, identificación de limitaciones y propuesta de referencias, según lo comunicado por el usuario.
- OpenAI Codex: redacción, integración en Quarto y validación. Modelo comunicado al agente: GPT-6; nivel de esfuerzo no disponible.

## Prompt íntegro

````text
# Ejercicio 6: Diseño de investigación e inferencia causal

Lee AGENTS.md y respeta la estructura actual del proyecto Quarto.

Conserva intactos los ejercicios 1 a 5, incluidos sus scripts, secciones, resultados y registros de IA.

## 1. Enunciado

Consulta el enunciado original del ejercicio 6 en practicas/practica_01/enunciado.pdf y reproduce fielmente su contenido.

El objetivo es identificar el diseño de investigación con mayor capacidad para establecer relaciones causales y justificar la elección mediante al menos cuatro razones.

## 2. Respuesta principal

Identifica el ensayo controlado aleatorizado (Randomized Controlled Trial, RCT) como el diseño experimental de referencia para establecer relaciones causales, cuando resulta ética y metodológicamente viable y está correctamente ejecutado.

Fundamenta la respuesta mediante los siguientes aspectos.

### 2.1. Aleatorización

La asignación aleatoria de los participantes a los grupos de intervención y control reduce el riesgo de confusión al favorecer, en expectativa, el equilibrio de factores pronósticos conocidos y desconocidos.

Aclara que la aleatorización no garantiza un equilibrio perfecto en cada muestra concreta.

### 2.2. Manipulación de la intervención

El investigador asigna experimentalmente la intervención, lo que permite estudiar sus consecuencias sobre la variable de respuesta.

Distingue esta asignación de la observación de exposiciones preexistentes en estudios observacionales.

### 2.3. Grupo de control

La existencia de un grupo de comparación permite aproximar el resultado contrafactual medio: qué habría ocurrido en ausencia de la intervención o bajo una intervención alternativa.

### 2.4. Precedencia temporal

La intervención se asigna antes de evaluar el resultado, lo que permite establecer el orden temporal necesario para una interpretación causal.

Aclara que la precedencia temporal es necesaria, pero no suficiente por sí sola para demostrar causalidad.

### 2.5. Enmascaramiento

Cuando resulta viable, el enmascaramiento de participantes, profesionales y evaluadores contribuye a reducir determinados sesgos de comportamiento, medición y evaluación.

Distingue el enmascaramiento de la ocultación de la secuencia de asignación.

No presentes el doble ciego como un requisito indispensable de todos los ensayos aleatorizados.

### 2.6. Estandarización experimental

La aplicación de protocolos comparables, criterios homogéneos de medición y procedimientos de seguimiento contribuye a reducir diferencias sistemáticas ajenas a la intervención.

## 3. Fundamentación mediante resultados potenciales

Introduce brevemente el marco de resultados potenciales.

Sea $Y_i(1)$ el resultado potencial del individuo $i$ bajo la intervención y $Y_i(0)$ el resultado potencial bajo la condición de control.

El efecto causal medio se define como:

$$
ATE=E[Y(1)-Y(0)].
$$

El problema fundamental de la inferencia causal consiste en que no pueden observarse simultáneamente ambos resultados potenciales para un mismo individuo.

Explica que, bajo una asignación aleatoria correctamente realizada y los supuestos pertinentes de consistencia, ausencia de interferencia y observación adecuada de los resultados, la diferencia entre las medias de los grupos permite estimar el efecto causal medio de la asignación.

$$
\widehat{ATE}=\overline{Y}_{T=1}-\overline{Y}_{T=0}.
$$

Distingue el efecto de la asignación del efecto de recibir efectivamente el tratamiento cuando existe incumplimiento.

No desarrolles extensamente el marco contrafactual; debe complementar la respuesta principal.

## 4. Comparación con otros diseños

Incluye una comparación breve con:

- Estudios observacionales transversales.
- Estudios de casos y controles.
- Estudios de cohortes.
- Estudios cuasiexperimentales.

Explica que estos diseños pueden aportar evidencia causal bajo determinados supuestos y estrategias de identificación, aunque no disponen necesariamente de las mismas garantías frente a la confusión que proporciona una asignación aleatoria correctamente realizada.

No establezcas una jerarquía universal que ignore la calidad metodológica y el contexto de investigación.

## 5. Limitaciones

Reconoce brevemente:

- Restricciones éticas.
- Costes y dificultades operativas.
- Incumplimiento de la intervención.
- Pérdidas durante el seguimiento.
- Posibles limitaciones de validez externa.

Distingue la capacidad para establecer relaciones causales en las condiciones estudiadas de la posibilidad de generalizar los resultados a otras poblaciones.

## 6. Representación gráfica

Incluye, si resulta sencillo y compatible con la configuración actual de Quarto, un esquema conceptual con la siguiente estructura:

Población de estudio
→ Participantes elegibles
→ Asignación aleatoria
→ Grupo de intervención / Grupo de control
→ Medición del resultado en ambos grupos
→ Comparación de resultados

La figura es conceptual y no representa datos experimentales.

No utilices imágenes externas ni introduzcas nuevas dependencias para generar este esquema.

Si la incorporación del esquema complica la compilación, omítelo. La justificación textual y matemática tiene prioridad.

## 7. Referencias académicas

Utiliza referencias metodológicas fiables y verificables, preferentemente:

Hernán, M. A., y Robins, J. M. (2020). Causal Inference: What If. Chapman & Hall/CRC.

Recurso oficial:
https://miguelhernan.org/whatifbook

Puedes incorporar una referencia adicional sobre ensayos controlados aleatorizados si dispones de acceso a una fuente fiable.

No inventes páginas, citas textuales, identificadores DOI ni referencias bibliográficas.

Distingue las referencias externas del material docente de la UNED.

## 8. Integración en Quarto

Actualiza:

- practicas/practica_01/secciones/ejercicio_06.qmd
- practicas/practica_01/ia/ejercicio_06.md

Si se genera una figura, guárdala en resultados/ejercicio_06.png o resultados/ejercicio_06.pdf.

Organiza la resolución de la siguiente manera:

1. Enunciado.
2. Diseño seleccionado.
3. Justificación metodológica.
4. Fundamentación causal.
5. Limitaciones y conclusión.
6. Utilización de inteligencia artificial.

Redacta en español académico, con claridad y precisión.

Mantén una extensión proporcionada al valor de dos puntos del ejercicio.

No es necesario implementar simulaciones ni crear un script R para este ejercicio teórico.

## 9. Registro académico de IA

Conserva íntegramente este prompt y el diálogo correspondiente en ia/ejercicio_06.md.

Identifica las contribuciones:

- ChatGPT (GPT-6.2): selección del diseño, fundamentación metodológica y matemática, identificación de limitaciones y propuesta de referencias.
- OpenAI Codex: redacción, integración en Quarto y validación del documento.

Registra el modelo de Codex y el nivel de esfuerzo cuando estén disponibles.

No inventes información sobre los modelos utilizados ni atribuyas al estudiante verificaciones que no haya realizado.

## 10. Validación final

Comprueba que:

- La resolución responde al enunciado original.
- Se presentan al menos cuatro razones diferenciadas.
- No se confunde asociación con causalidad.
- No se atribuyen garantías absolutas a la aleatorización.
- Las fórmulas matemáticas se representan correctamente.
- Las referencias bibliográficas son verificables.
- El documento compila correctamente en PDF y HTML.
- Los ejercicios anteriores permanecen intactos.
- git diff --check no detecta errores.

Presenta un resumen de los cambios, las referencias utilizadas y las validaciones realizadas.

No realices todavía una revisión editorial global del informe.

No realices commit ni push automáticamente.
````

## Diálogo y decisiones

> Vou consultar o enunciado original no PDF e a referência metodológica indicada, registrar os hashes dos exercícios anteriores e redigir a seção teórica. Depois validarei as fórmulas, as compilações e a integridade dos arquivos.

> O enunciado original pede o desenho com maior capacidade causal e ao menos quatro razões; incluí as seis solicitadas, distinguindo o efeito da atribuição do efeito de receber o tratamento. O esquema foi incorporado como texto matemático, sem dependências adicionais.

Codex consultó el PDF original mediante `pdftotext -layout`, reprodujo el enunciado y su rúbrica, verificó la página oficial de Hernán y la documentación de CDC, y redactó una respuesta teórica sin simular ni modificar los ejercicios anteriores. La revisión académica del estudiante está pendiente; no se le atribuyen comprobaciones.

Se compilaron correctamente HTML y PDF con `XDG_CACHE_HOME=/tmp/uned-quarto-cache quarto render practicas/practica_01/practica_01.qmd --to html` y `quarto render practicas/practica_01/practica_01.qmd --to pdf`. Se comprobó el texto del PDF generado, incluidas las expresiones matemáticas y el enunciado, y la presencia de seis razones. Los hashes SHA-256 de los ejercicios 1–5 coincidieron con los registrados antes del trabajo; `git diff --check` no informó errores. No se realizó una revisión editorial global.

## Respuesta final de Codex

Se completó el ejercicio 6 con el enunciado original, seis razones metodológicas, resultados potenciales, comparación de diseños y limitaciones. El ensayo aleatorizado se presenta como referencia condicionada a su viabilidad y calidad, distinguiendo asignación de tratamiento recibido. Las referencias externas son Hernán y Robins (2020) y el manual GRADE de CDC. El informe compiló en HTML y PDF; se verificaron el enunciado, las fórmulas, los hashes de los ejercicios 1–5 y `git diff --check`. La revisión académica del estudiante queda pendiente. No se realizaron commit ni push.

## Nota de revisión académica y editorial global

Las contribuciones de ChatGPT (GPT-6.2) son las comunicadas por el usuario en el prompt original; Codex implementó o redactó y validó según lo documentado arriba. Las transcripciones originales de las consultas a ChatGPT no están incluidas en este registro y quedan pendientes de incorporación. El estudiante proporcionó los requisitos y debe realizar la revisión académica y estadística; no se le atribuyen comprobaciones aún no documentadas. En la revisión global, Codex editó la presentación sin regenerar los resultados. Se conservan íntegros los mensajes registrados anteriormente.
