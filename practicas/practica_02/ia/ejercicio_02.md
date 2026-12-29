# Registro de utilización de inteligencia artificial — Ejercicio 2

## Herramientas y alcance

- **ChatGPT Desktop.** Según el estudiante, la conversación ayudó a construir el ejemplo de los paquetes Wi-Fi y a interpretar el error estándar. Quedan pendientes la transcripción de las preguntas y respuestas de esa conversación y la identificación del modelo y del esfuerzo de esa sesión.
- **OpenAI Codex.** GPT-6.2 Sol, esfuerzo Medium, según la configuración comunicada por el estudiante para esta intervención. Codex verificó el ejemplo en R, redactó la justificación en español y actualizó el anexo. La revisión personal del estudiante queda pendiente.
- **Antigravity (CLI).** Revisión independiente y planificación de ajustes realizadas con **Gemini Neon** (esfuerzo alto / *High*). La edición de archivos, compilación y comprobaciones finales fueron ejecutadas en modo ejecución (el identificador exacto del modelo de ejecución no está expuesto en el entorno). La revisión personal del estudiante queda pendiente.

## Solicitud del estudiante a Codex

```text
mudei o modelo para gpt-6.2-sol medium.
Na raiz ~/edu/uned/med, leia AGENTS.md, o enunciado da prática 2 e a
estrutura atual do relatório e do anexo de IA. Trabalhe no exercício 2.

O enunciado afirma que, numa tabela 2 × 2, o valor da estatística z
para a diferença de duas proporções e o da estatística qui-quadrado
da razão de verossimilhanças são assintoticamente equivalentes.

Marque b) Falso e apresente uma justificativa completa e concisa em
practicas/practica_02/secciones/ejercicio_02.qmd. Procure manter o
corpo da resposta em aproximadamente meia página, conforme o enunciado.

1. Considere dois grupos binomiais independentes e a hipótese nula
   H0: p1 = p2 = p, com 0 < p < 1. Explique que, sob H0, quando
   ambos os tamanhos amostrais crescem em proporções estáveis e
   positivas, z converge em distribuição para N(0,1), enquanto
   G², a estatística da razão de verossimilhanças, converge para
   qui-quadrado com 1 grau de liberdade.

2. Use a estatística z com proporção combinada sob H0, sem correção
   de continuidade. Mostre que z² coincide com o qui-quadrado de
   Pearson X² nessa tabela. Justifique brevemente, por expansão de
   Taylor ou por um resultado estatístico estabelecido e identificado,
   que G² − X² converge em probabilidade para zero sob H0. Assim,
   G² e z² são assintoticamente equivalentes. Distingua essa relação
   da mera coincidência das distribuições limite.

3. Ilustre com uma tabela hipotética de pacotes Wi-Fi, independente
   da simulação do exercício 1. Use esta ordem para calcular z:

   Distância    Recebidos    Perdidos
   20 m             40          60
   10 m             60          40

   Mostre a proporção combinada de 0,50 e o erro-padrão da diferença
   de aproximadamente 0,07071, ou 7,07 pontos percentuais.
   Calcule z ≈ −2,8284, z² = 8 e G² ≈ 8,0542. Explique que inverter
   a ordem dos grupos troca o sinal de z e preserva G².

   Para tornar o cálculo intuitivo, mostre que, sob H0, cada célula
   tem frequência esperada 50. Assim,
   G² = 2[120 ln(60/50) + 80 ln(40/50)].
   Use o exemplo para ilustrar a diferença entre as estatísticas
   e a justificativa teórica para estabelecer o resultado assintótico.

4. Confira os valores em R base, com um script reproduzível do
   exercício 2. Calcule G² diretamente pelas frequências observadas
   e esperadas e confira z² com chisq.test(..., correct = FALSE).
   Salve a saída em resultados/ e mantenha o código fora do corpo
   da resposta. Confira os arredondamentos antes de redigir o texto.

5. Registre o prompt, as respostas relevantes, a integração das
   explicações e os cálculos executados em ia/ejercicio_02.md.
   Identifique a ferramenta, o modelo e o esforço de cada sessão
   conforme os dados disponíveis. A discussão no Desktop ajudou
   a construir o exemplo dos pacotes e a interpretar o erro-padrão.
   Inclua o registro do exercício 2 no anexo de IA e ajuste o título
   do anexo se ainda mencionar apenas o exercício 1.

6. Compile o relatório em PDF e HTML e o anexo de IA em HTML.
   Confira a paginação, a legibilidade das fórmulas e a inclusão do
   registro do exercício 2. Informe os arquivos alterados, os valores
   calculados e eventuais transcrições ainda pendentes.
```

## Respuesta de Codex e integración

**b) Falso.** El signo de $z$ expresa la dirección de la diferencia. Bajo la hipótesis nula, $z$ converge en distribución a una normal estándar y $G^2$ a una ji cuadrado con un grado de libertad. En la respuesta se muestra la igualdad exacta $X^2=z^2$ con la proporción combinada y se usa Taylor para demostrar que $G^2-z^2$ converge en probabilidad a cero.

Se incorporó el ejemplo propuesto en el orden 20 m menos 10 m. El error estándar estima la desviación típica de la diferencia de proporciones en muestreos repetidos bajo la hipótesis nula. La diferencia observada de −20 puntos porcentuales equivale a −2,8284 errores estándar. Las cuatro frecuencias esperadas de 50 permiten agrupar los términos del logaritmo por recuentos de 60 y 40. El ejemplo ilustra la diferencia entre estadísticos y la demostración establece la equivalencia asintótica.

## Ejecución y comprobaciones

Codex creó y ejecutó desde la raíz `Rscript practicas/practica_02/ejercicio_02.R` con R 4.3.3. El script calcula las frecuencias esperadas a partir de la proporción combinada, evalúa directamente $G^2$ y comprueba las esperadas y $z^2$ con `chisq.test(observadas, correct = FALSE)`. También verifica el cambio de signo y la invariancia de $G^2$ al invertir las filas.

La salida guardada en `resultados/ejercicio_02.txt` dio una proporción combinada de 0,50, un error estándar de 0,07071 (7,07 puntos porcentuales), $z=-2{,}8284$, $z^2=X^2=8$ y $G^2=8{,}0542$ con los redondeos indicados. Con el orden inverso, $z=2{,}8284$ y $G^2=8{,}0542$.

Se incorporaron los valores comprobados a `secciones/ejercicio_02.qmd` y se actualizó `anexo_ia.qmd`. Codex compiló el informe con `quarto render practicas/practica_02/practica_02.qmd --to pdf` y el mismo comando con `--to html`. Se inspeccionó la página 4 del PDF y se comprobó la presencia de la tabla y las fórmulas MathML en HTML. El anexo se generó con `quarto render practicas/practica_02/anexo_ia.qmd --to html`.

## Revisión y ajustes aplicados con Antigravity

### Prompt del estudiante

```text
Aplique os três ajustes que você recomendou na revisão do exercício 2
em ~/edu/uned/med. Leia AGENTS.md e confira o estado atual dos arquivos.

1. Use “El estadístico de razón de verosimilitudes” na abertura e explicite
   que a equivalência assintótica envolve G² e z².

2. Acrescente X² = soma[(O−E)²/E] à igualdade existente para conectar a
   definição por células à expansão de Taylor.

3. No exemplo Wi-Fi, explicite p̂1 = 0,40, p̂2 = 0,60 e a diferença −0,20.
   Explique que 120 e 80 em G² resultam das duas células de 60 e das duas
   células de 40.

Mantenha a resposta concisa. Atualize o registro de IA do exercício 2
com este prompt, as alterações e sua identificação de ferramenta,
modelo e esforço efetivamente disponíveis.

Compile o relatório em PDF e HTML e o anexo de IA em HTML. Confira
a legibilidade das fórmulas e a paginação. Informe os arquivos alterados
e qualquer pendência.
```

### Alteraciones aplicadas

En `practicas/practica_02/secciones/ejercicio_02.qmd` se aplicaron tres ajustes puntuales (sin modificar `ejercicio_02.R` ni `resultados/ejercicio_02.txt`, previamente verificados):

1. En la apertura se sustituyó «La estadística» por «El estadístico de razón de verosimilitudes» y se explicitó que $G^2$ es asintóticamente equivalente a $z^2$, no a $z$ (que puede ser negativo y converge a $N(0,1)$, frente a $G^2 \ge 0$ con límite $\chi^2_1$).
2. En la ecuación destacada se cambió `\qquad` por `\quad` y se incorporó $X^2 = \sum (O-E)^2/E$ antes de la expresión agrupada por filas, definiendo $O$ y $E$ en su primera aparición y eliminando la frase redundante al inicio del párrafo de Taylor.
3. En el ejemplo de paquetes Wi-Fi se explicitaron $\hat p_1 = 0{,}40$ (20 m), $\hat p_2 = 0{,}60$ (10 m), la diferencia $\hat p_1 - \hat p_2 = -0{,}20$, el cociente $z \approx -0{,}20/0{,}07071 \approx -2{,}8284$ y que los coeficientes $120$ y $80$ en $G^2$ provienen de agrupar las dos celdas de 60 y las dos de 40.

### Compilación y verificaciones

Desde `/home/thiago/edu/uned/med`, con cachés temporales en `/tmp`, se ejecutaron:

- `quarto render practicas/practica_02/practica_02.qmd --to pdf` (salida: `_output/practicas/practica_02/practica_02.pdf`).
- `quarto render practicas/practica_02/practica_02.qmd --to html` (salida: `_output/practicas/practica_02/practica_02.html`).
- `quarto render practicas/practica_02/anexo_ia.qmd --to html` (salida movida a `_output/practicas/practica_02/anexo_ia.html`, dado que `anexo_ia.qmd` no figura en `project.render` de `_quarto.yml`).

Se inspeccionó visualmente el PDF generado: el Ejercicio 2 permanece íntegro en la página 4 (algo más de media página), todas las fórmulas se muestran centradas y sin desbordar los márgenes, y el breve bloque final «Anexo de inteligencia artificial» pasó a la página 5. En el HTML del informe se confirmó la presencia del texto actualizado y de las fórmulas MathML. Quedan pendientes la revisión personal del estudiante, la transcripción/identificación de la sesión de ChatGPT Desktop y la resolución de los ejercicios 3 a 6.

## Reorganización de presentación y legibilidad con Antigravity

### Prompt del estudiante

```text
Revise a apresentação do exercício 2 em
practicas/practica_02/secciones/ejercicio_02.qmd.

A leitura ficou densa por haver muitas fórmulas dentro dos parágrafos.
Reorganize o texto para que cada parágrafo desenvolva uma ideia e as
equações principais apareçam em blocos matemáticos separados.

Organize a resposta nesta sequência:

1. Resposta b) Falso e uma frase curta com a razão.
2. Hipóteses e definição das proporções.
3. Fórmula de z em um bloco separado.
4. Igualdade entre o qui-quadrado de Pearson e z² em outro bloco.
5. Justificativa assintótica com a expansão de Taylor em bloco próprio,
   seguida da conclusão G² − z² → 0 em probabilidade sob H0.
6. Tabela do exemplo Wi-Fi, seguida das contas do erro-padrão, de z e
   de G², distribuídas em blocos legíveis.

Use aligned quando ajudar a acompanhar uma conta em etapas. Deixe no
texto corrido apenas símbolos e expressões curtas. Preserve as hipóteses,
a justificativa matemática e os valores conferidos.

Priorize a legibilidade, aceitando ultrapassar um pouco a meia página
aproximadamente recomendada. Evite comprimir o conteúdo com fonte menor
ou margens reduzidas. Confira que nenhuma equação ultrapasse a largura
da página ou fique separada da explicação correspondente.

Atualize o registro de IA, compile PDF e HTML e confira visualmente
a seção. Informe a extensão final e os arquivos alterados.
```

### Herramienta y modelo

- **Antigravity (CLI).** Planificación de la reorganización con **Gemini Neon** (esfuerzo alto / *High*). La edición, compilación y verificación visual se ejecutaron en modo ejecución (el identificador exacto del modelo de ejecución no está expuesto en el entorno).

### Cambios realizados y verificaciones

Se reescribió `practicas/practica_02/secciones/ejercicio_02.qmd` (sin modificar `ejercicio_02.R`, `resultados/ejercicio_02.txt`, fuentes ni márgenes), separando cada idea en su propio párrafo y colocando las ecuaciones principales en seis bloques matemáticos independientes (`aligned` en $X^2 = z^2$, expansión de Taylor, $\mathrm{EE}$/$z$/$z^2$ y cálculo de $G^2$). Para evitar un salto de línea con «1:» huérfano antes de la tabla del ejemplo Wi-Fi, se ajustó la frase introductoria a «Ejemplo hipotético de paquetes Wi-Fi (independiente del ejercicio 1):». Se preservaron todas las hipótesis, la demostración y los valores numéricos verificados.

Se recompilaron desde la raíz (con cachés temporales en `/tmp`):

- `quarto render practicas/practica_02/practica_02.qmd --to pdf` → `_output/practicas/practica_02/practica_02.pdf`.
- `quarto render practicas/practica_02/practica_02.qmd --to html` → `_output/practicas/practica_02/practica_02.html`.
- `quarto render practicas/practica_02/anexo_ia.qmd --to html` (movido a `_output/practicas/practica_02/anexo_ia.html`).

En la inspección visual del PDF, el Ejercicio 2 ocupa aproximadamente **1,15 páginas** (la página 4 completa y el inicio de la página 5, con el bloque de $G^2$ junto a su frase introductoria y conclusión). Ninguna ecuación desborda los márgenes ni queda separada de su explicación. En el HTML se verificaron los seis bloques `display="block"`, cuatro tablas `<mtable>` y ausencia de errores de renderizado en MathML visible. Quedan pendientes la revisión personal del estudiante, la transcripción/identificación de la sesión de ChatGPT Desktop y la resolución de los ejercicios 3 a 6.

## Simplificación de la respuesta en el informe

**OpenAI Codex, GPT-6.2 Sol.** El estudiante comunicó el esfuerzo Medium para la sesión de Codex. La configuración de esta intervención no se confirmó por separado.

### Solicitud literal

```text
tualize a seção
practicas/practica_02/secciones/ejercicio_02.qmd com a versão abaixo.

Use esta redação como referência principal, ajustando apenas a sintaxe
Quarto/LaTeX e a diagramação quando necessário. A demonstração por Taylor
pode ser retirada da resolução. Dispense sua inclusão como conteúdo
adicional no anexo, preservando os registros históricos dos diálogos de IA.

--- INÍCIO DO TEXTO ---

**b) Falso.** La equivalencia asintótica corresponde a $G^2$ y $z^2$.

Consideremos dos grupos binomiales independientes. Bajo la hipótesis nula
$H_0:p_1=p_2$, se estima una probabilidad común mediante la proporción
combinada $\hat p$. El estadístico de comparación es

$$
z=\frac{\hat p_1-\hat p_2}
{\sqrt{\hat p(1-\hat p)(1/n_1+1/n_2)}}.
$$

En una tabla $2\times2$, sin corrección de continuidad, se cumple
exactamente $z^2=X^2$, donde $X^2$ es el estadístico chi-cuadrado de Pearson.
Bajo $H_0$, con probabilidades interiores a $(0,1)$ y ambos tamaños
muestrales creciendo en proporciones estables y positivas, los estadísticos
de Pearson y de razón de verosimilitudes son asintóticamente equivalentes:

$$
G^2-X^2\xrightarrow{p}0
\quad\Longrightarrow\quad
G^2-z^2\xrightarrow{p}0.
$$

El estadístico $z$ converge a una normal estándar y puede ser negativo,
mientras que $G^2$ es no negativo y converge a una distribución
chi-cuadrado con un grado de libertad.

Por ejemplo, consideremos estos paquetes Wi-Fi hipotéticos:

| Distancia | Recibidos | Perdidos |
|:---|---:|---:|
| 20 m | 40 | 60 |
| 10 m | 60 | 40 |

La proporción combinada es $0{,}50$, por lo que se esperan 50 paquetes
por celda. El error estándar de la diferencia es aproximadamente
$0{,}07071$, equivalente a 7,07 puntos porcentuales. Así,

$$
z=\frac{0{,}40-0{,}60}{0{,}07071}
\approx-2{,}8284,
\qquad z^2=8.
$$

Agrupando las dos celdas de 60 y las dos de 40, se obtiene

$$
G^2=2\left[120\ln\left(\frac{60}{50}\right)
+80\ln\left(\frac{40}{50}\right)\right]
\approx8{,}0542.
$$

Al invertir las filas, $z$ cambia de signo y $G^2$ conserva su valor.
El ejemplo ilustra la distinción y el resultado asintótico fundamenta
la respuesta.

--- FIN DEL TEXTO ---

Comprueba que los valores coinciden con la salida existente del ejercicio 2.
Ten presente que z² = 8 se obtiene con los valores sin redondear.

Cuida el espacio entre párrafos y ecuaciones. Mantén cada explicación
junto a su fórmula y procura evitar una página adicional con unas pocas
líneas. Conserva el tamaño de letra y los márgenes del proyecto.

Registra este prompt y la decisión de simplificar la exposición en
ia/ejercicio_02.md, incluyendo la identificación disponible de herramienta,
modelo y esfuerzo de esta intervención. Actualiza el anexo de IA en HTML.

Compile el informe en PDF y HTML e inspecciona la sección resultante.
Informa los archivos alterados, la extensión final del ejercicio y
cualquier problema pendiente. La reorganización general del resumen
y del anexo de IA queda para la diagramación final de la práctica 2.
```

### Integración y comprobaciones de Codex

Se adoptó la redacción del estudiante en `secciones/ejercicio_02.qmd`. Para simplificar la exposición se retiró la demostración por Taylor y se mantuvo la convergencia en probabilidad de la diferencia. Los diálogos anteriores se conservaron íntegros.

Se recalcularon en R las expresiones de `ejercicio_02.R` sin escribir la salida y se compararon las líneas con `resultados/ejercicio_02.txt`. Coincidieron. El error estándar sin redondear es aproximadamente 0,0707106781186548 y $z$ es aproximadamente −2,82842712474619. El valor $z^2=8$ se obtiene antes de redondear y coincide con el estadístico de Pearson. La diferencia de unas unidades en el último decimal de la representación en R se debe a la aritmética de punto flotante. El valor de $G^2$ redondeado es 8,0542.

Se compiló `practica_02.qmd` en PDF y HTML con Quarto. La inspección de la página 4 confirmó que las cuatro ecuaciones y la tabla quedan junto a sus explicaciones. El ejercicio ocupa unos dos tercios del área útil de esa página. Se comprobó la presencia de los cuatro bloques matemáticos en HTML. Se regeneró el anexo HTML a partir de `anexo_ia.qmd`. La revisión personal del estudiante y las transcripciones pendientes indicadas anteriormente siguen abiertas.
