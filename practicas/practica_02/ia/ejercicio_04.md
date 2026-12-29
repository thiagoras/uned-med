# Registro de utilización de inteligencia artificial — Ejercicio 4

## Herramienta, versión, modelo y alcance

- **Herramienta:** Antigravity CLI, versión **1.6.5** (comunicada por el usuario).
- **Modelo y esfuerzo de razonamiento:** **Gemini Neon**, esfuerzo **High**, según la configuración comunicada por el usuario para esta sesión.
- **Origen y limitación de identificación:** La herramienta, versión, modelo y esfuerzo fueron comunicados por el usuario; la sesión opera en un flujo de dos fases (planificación y ejecución), de modo que no se dispone de una confirmación independiente del identificador exacto del modelo empleado en la fase de ejecución de ediciones y compilación.
- **Alcance:** Simulación en R del problema clásico de Monty Hall (30 000 rondas, semilla 20261229), ajuste y comparación de regresión logística (`glm`) y análisis discriminante lineal (`MASS::lda`), redacción de la sección en español, registro en `ia/` y compilación del informe y del anexo de IA. La revisión personal del estudiante queda pendiente.

## Prompt del estudiante

```text
Resolva o exercício 4 da prática 2 no projeto:

  /home/thiago/edu/uned/med

Leia AGENTS.md, o enunciado da prática 2 e a organização atual dos scripts,
resultados, seções Quarto e registros de IA.

O exercício pergunta se regressão logística e análise discriminante podem
ser usadas para explicar Monty Hall e qual técnica estatística multivariada
é mais adequada. A rubrica atribui até 1 ponto ao código e até 1 ponto à
interpretação. O documento entregue deve incluir o código utilizado.

1. Simulação do jogo

Crie um script reproduzível que simule 30.000 rodadas independentes do
Monty Hall clássico. Use a semente 20261229 e implemente estas regras:

- o prêmio é colocado uniformemente em uma das três portas;
- o jogador escolhe inicialmente uma porta, independentemente do prêmio;
- o apresentador conhece a posição do prêmio, abre uma porta diferente da
  escolhida e sempre mostra uma porta vazia;
- quando houver duas portas elegíveis para abertura, escolha uma ao acaso;
- o apresentador sempre oferece a troca;
- atribua aleatoriamente a cada rodada a estratégia manter ou trocar,
  com probabilidade 0,5 para cada uma, independentemente dos demais sorteios;
- a troca leva à única outra porta que permanece fechada.

Registre as portas, a estratégia e o resultado. Use:
X = 0 para manter e X = 1 para trocar;
Y = 0 para derrota e Y = 1 para vitória.

Verifique a consistência das regras, incluindo que o apresentador nunca
abre a porta escolhida nem revela o prêmio.

2. Resultados descritivos

Apresente o número de rodadas, vitórias e derrotas e a proporção de
vitórias por estratégia. Compare as proporções com as probabilidades
teóricas de 1/3 ao manter e 2/3 ao trocar.

Use somente estratégia como preditora dos modelos. A posição do prêmio
e as outras informações da simulação servem para gerar e conferir o jogo.

3. Regressão logística

Ajuste glm(Y ~ X, family = binomial(link = "logit")).

Apresente a convergência, os coeficientes, as probabilidades estimadas
de vitória para manter e trocar e a odds ratio associada à troca.

Compare os valores estimados com as referências teóricas:

- intercepto = −ln(2);
- coeficiente de X = ln(4);
- odds ratio = 4;
- probabilidades de vitória = 1/3 e 2/3.

Diferencie a odds ratio de 4 da razão de probabilidades de 2.

4. Análise discriminante linear

Ajuste uma LDA com estratégia como preditora e vitória/derrota como
grupos. Use MASS::lda se o pacote estiver disponível. Relate as
probabilidades a priori adotadas e as probabilidades posteriores
estimadas de vitória para cada estratégia.

Explique a hipótese de normalidade dentro dos grupos e de covariância
comum da LDA clássica. Como X é binária, a hipótese de normalidade
não é satisfeita. Discuta a implicação dessa limitação nos resultados
efetivamente obtidos.

Se apresentar uma matriz de classificação ou acurácia calculada nos dados
de ajuste, identifique-a como desempenho aparente. Avalie também as
probabilidades previstas, pois a acurácia sozinha não responde ao objetivo
do exercício.

5. Comparação e conclusão

Construa uma tabela com as probabilidades teóricas e as probabilidades
estimadas por logística e LDA para cada estratégia.

Explique o que cada método consegue representar. Para o objetivo de
estimar e interpretar a probabilidade de vitória segundo a estratégia,
avalie a adequação da regressão logística em comparação com a LDA.

Justifique a escolha com as características do problema, as hipóteses
dos métodos e os resultados obtidos. Distinga o ajuste estatístico
da explicação probabilística do paradoxo, que depende das regras do
apresentador. Delimite a conclusão aos métodos comparados.

6. Arquivos e relatório

Salve o script e os resultados numéricos em practicas/practica_02/,
seguindo a organização existente.

Complete secciones/ejercicio_04.qmd com:
- descrição breve das regras;
- explicação das probabilidades teóricas;
- código utilizado, incluído de forma legível;
- resultados dos dois métodos;
- comparação, interpretação e conclusão.

Procure usar duas páginas para a resolução. Priorize legibilidade e
evite tabelas ou gráficos redundantes.

7. Registro de IA e verificação

Crie ia/ejercicio_04.md com este prompt, as respostas relevantes,
as decisões, a execução e a identificação disponível de ferramenta,
versão, modelo e esforço de raciocínio. A configuração comunicada pelo
usuário é Antigravity CLI 1.6.5, Gemini Neon, High. Indique a origem dessa
identificação e qualquer limitação para confirmar o modelo de execução.

Inclua o registro no anexo atual. Mantenha a reorganização geral do
resumo e do anexo para a diagramação final da prática 2.

Execute o script, confira os resultados e compile o relatório em PDF
e HTML e o anexo em HTML. Inspecione a apresentação do código, das
fórmulas e das tabelas. Informe os arquivos alterados, os resultados
principais e as pendências.
```

## Decisiones y respuestas relevantes

- **Simulación e integridad de reglas:** Se implementó `practicas/practica_02/ejercicio_04.R` en forma vectorizada con semilla `20261229` y `n = 30000L`. Cuando la elección inicial no coincide con el premio, la puerta abierta es `6L - premio - eleccion_inicial`; cuando coincide, se selecciona uniformemente una de las otras dos puertas mediante desplazamiento aleatorio `{1, 2}` módulo 3. Se validaron todas las restricciones con `stopifnot`.
- **Inclusión literal del código:** Siguiendo el patrón de la práctica 1, `secciones/ejercicio_04.qmd` lee e incluye literalmente el bloque delimitado por `# --- INICIO CODIGO ---` y `# --- FIN CODIGO ---` de `ejercicio_04.R` (55 líneas, máximo 76 caracteres) mediante `knitr`, sin reejecutar la simulación al compilar.
- **Análisis comparativo:** Se usó únicamente `X` como predictora en ambos modelos (`glm` binomial logit y `MASS::lda`). Se explicó la saturación de la logística en una tabla $2\times 2$, la diferencia entre *odds ratio* ($\approx 4$) y razón de probabilidades ($\approx 2$), el incumplimiento de normalidad intragrupo en la LDA para una predictora binaria y su efecto cuantitativo (pendiente logit $(\hat\mu_1-\hat\mu_0)/\hat s_p^2=1{,}4593$, límite teórico $1{,}5\neq\ln 4$, sesgando las probabilidades posteriores en cerca de $\pm 1{,}2$ puntos porcentuales).
- **Desempeño aparente y alcance:** La exactitud y la matriz de clasificación se presentaron explícitamente como desempeño aparente en los datos de ajuste (idéntico en ambos modelos: 0,6631), remarcando que no detectan el sesgo de calibración de la LDA. Se distinguió el ajuste estadístico de la explicación probabilística de la paradoja y se limitó la conclusión a las dos técnicas comparadas.

## Ejecución real y resultados principales

Se ejecutó desde `/home/thiago/edu/uned/med`:

- `Rscript practicas/practica_02/ejercicio_04.R` (R 4.3.3, `MASS` 7.3-60.0.1).
- Archivos generados en `practicas/practica_02/resultados/`: `ejercicio_04_datos.csv`, `ejercicio_04_descriptivo.csv`, `ejercicio_04_comparacion.csv` y `ejercicio_04_resumen.txt`.

Resultados verificados:

- **Descriptivo (30 000 rondas):** 14 801 victorias (49,34 %) y 15 199 derrotas (50,66 %). Mantener ($X=0$): 15 193 rondas, 5051 victorias, 10 142 derrotas (0,332456). Cambiar ($X=1$): 14 807 rondas, 9750 victorias, 5057 derrotas (0,658472). Razón de probabilidades observada: 1,980632.
- **Regresión logística:** convergencia `TRUE`, sin avisos. Intercepto $-0{,}697099$ (EE $0{,}017222$; teórico $-\ln 2\approx -0{,}693147$), coeficiente de `X` $1{,}353593$ (EE $0{,}024431$; teórico $\ln 4\approx 1{,}386294$). $\widehat{\mathrm{OR}}=3{,}871310$ (IC 95 % de Wald $[3{,}690302;\;4{,}061195]$; teórica 4). Probabilidades ajustadas: 0,332456 y 0,658472.
- **LDA (`MASS::lda`):** probabilidades *a priori* empíricas 0,506633 (`Y=0`) y 0,493367 (`Y=1`). Medias de `X`: 0,332719 (`Y=0`) y 0,658739 (`Y=1`). Varianzas muestrales: 0,222032 (`Y=0`) y 0,224817 (`Y=1`; varianza teórica común $2/9\approx 0{,}222222$). Probabilidades posteriores estimadas: 0,320830 (`X=0`) y 0,670259 (`X=1`). Límite asintótico con *a priori* iguales: 0,320821 y 0,679179.
- **Matriz de clasificación aparente (ambos modelos):** 10 142 TN, 5057 FP, 5051 FN, 9750 TP; exactitud aparente 0,663067.

### Compilación e inspección visual

Desde `/home/thiago/edu/uned/med`, con cachés temporales en `/tmp`, se ejecutaron:

- `quarto render practicas/practica_02/practica_02.qmd --to pdf` → `_output/practicas/practica_02/practica_02.pdf`.
- `quarto render practicas/practica_02/practica_02.qmd --to html` → `_output/practicas/practica_02/practica_02.html`.
- `quarto render practicas/practica_02/anexo_ia.qmd --to html` (movido a `_output/practicas/practica_02/anexo_ia.html`).

En la inspección visual del PDF, el Ejercicio 4 ocupa aproximadamente **2,4 páginas** (páginas 6, 7 y la parte superior de la página 8, donde queda la subsección 4.4 con la tabla comparativa y la conclusión). El bloque de código literal (55 líneas, máximo 76 caracteres), las fórmulas y la tabla se muestran legibles y dentro de los márgenes. En el HTML del informe y del anexo se comprobó la presencia de las secciones, el código, la tabla comparativa, MathML y el registro de IA. La revisión personal del estudiante queda pendiente.

## Revisión independiente y correcciones

**Herramienta y modelo.** OpenAI Codex, GPT-6.2 Sol, tanto en la revisión como en la intervención de corrección. El estudiante había comunicado el esfuerzo Medium para Codex. No se dispone de confirmación independiente del esfuerzo efectivo de estas dos intervenciones.

### Solicitud de revisión

```text
Faça uma revisão do exercício 4 da prática 2 em ~/edu/uned/med.
Leia AGENTS.md, o enunciado, a seção Quarto, o script, os resultados
e o registro de IA do exercício.

Revise os arquivos sem alterá-los. Se executar os scripts, use uma cópia
temporária para conservar as saídas existentes.

Confira os seguintes pontos:

1. A simulação implementa corretamente Monty Hall clássico:
   o apresentador conhece o prêmio, abre sempre uma porta vazia diferente
   da escolhida e sempre oferece a troca. Quando existem duas portas
   elegíveis, a abertura é sorteada entre elas.

2. A estratégia é atribuída independentemente dos demais sorteios.
   A codificação é X=0 para manter, X=1 para trocar e Y=1 para vitória.
   Os modelos usam somente a estratégia como preditora.

3. As proporções observadas por estratégia são coerentes com a simulação.
   Confira a logística, suas probabilidades previstas, os coeficientes e
   a odds ratio. As referências teóricas são intercepto −ln(2),
   coeficiente ln(4), OR=4 e probabilidades 1/3 e 2/3.

4. Confira o ajuste da LDA, os grupos utilizados, as probabilidades a priori
   e a identificação correta da coluna de probabilidade posterior de
   vitória. Verifique a comparação com as probabilidades teóricas.

5. Avalie a explicação da limitação de usar estratégia binária na LDA
   gaussiana. Essa limitação deve ser discutida sem afirmar que o método
   é impossível de executar ou necessariamente incapaz de classificar.

6. Verifique se a escolha da técnica é justificada pelo objetivo de estimar
   e interpretar probabilidades, pelas hipóteses e pelos resultados.
   Se houver acurácia, confira se está identificada como aparente ou
   calculada em dados de avaliação. A comparação deve examinar também
   as probabilidades previstas.

7. Confira se o relatório inclui código legível e interpretação, como pede
   a rubrica. Verifique a distinção entre OR=4 e razão de probabilidades=2
   e a relação entre o ajuste estatístico e a explicação pelas regras do jogo.

Apresente achados por prioridade, indicando arquivo, trecho, motivo e
correção proposta. Se a resolução estiver adequada, informe isso.
Identifique o que foi efetivamente conferido, as limitações da revisão
e a ferramenta, modelo e esforço disponíveis para o registro de IA.
```

### Respuesta de Codex y comprobaciones

Codex ejecutó `Rscript practicas/practica_02/ejercicio_04.R` en una copia temporal con R 4.3.3 y MASS 7.3-60.0.1. Los cuatro archivos de salida coincidieron byte a byte con los originales. Se comprobó en las 30 000 rondas la puerta abierta, la elección final y la victoria. La asignación independiente de la estrategia se verificó en el código. Una realización aislada no demuestra independencia.

Se recalcularon a partir de las frecuencias los coeficientes logísticos, la OR, las probabilidades posteriores de la LDA y la exactitud aparente. Se comprobó la selección de la columna de victoria y la inclusión del código y la tabla en el informe. La solución cumplía la rúbrica. Codex recomendó precisar las referencias de las diferencias de la LDA, distinguir la clasificación de la elección de estrategia y calcular la razón de probabilidades con las frecuencias originales.

### Solicitud de corrección

```text
Aplique os três ajustes identificados na sua revisão do exercício 4.

1. Identifique explicitamente a referência de cada diferença em pontos
   percentuais da LDA: proporções observadas ou probabilidades teóricas.
   Fundamente a discussão do viés sistemático nos limites teóricos
   0,3208 e 0,6792.

2. Substitua “Ambos métodos identifican la estrategia óptima” por:
   “Ambos modelos asignan mayor probabilidad de victoria a cambiar.
   Con el umbral de 0,5, clasifican como victoria el cambio y como
   derrota la permanencia”.

3. Apresente a razão de probabilidades observada usando as frequências
   originais:
   (9750/14807)/(5051/15193) ≈ 1,9806.
   Ajuste a frase dos coeficientes para que “próximos a” se refira
   claramente às estimativas e aos respectivos valores teóricos.

Atualize o registro de IA com a revisão e as correções, identificando
a ferramenta, o modelo e o esforço disponíveis nesta intervenção.
Compile PDF, HTML e o anexo HTML e confira os trechos alterados.
Informe os arquivos modificados.
```

### Integración y verificación

Codex modificó `secciones/ejercicio_04.qmd` y este registro. En R se recalcularon las diferencias de la LDA a partir de `resultados/ejercicio_04_comparacion.csv`. En el orden mantener y cambiar, las diferencias en puntos porcentuales fueron −1,16 y +1,18 respecto a las proporciones observadas y −1,25 y +0,36 respecto a las probabilidades teóricas. La discusión del sesgo sistemático se fundamentó en los límites `plogis(c(-0.75, 0.75))`, aproximadamente 0,3208 y 0,6792, frente a 1/3 y 2/3.

Se incorporó la frase solicitada sobre la clasificación con umbral 0,5. Se separaron las estimaciones del intercepto y la pendiente de sus errores estándar y se comprobó que la razón de probabilidades calculada con las frecuencias originales es 1,980632, redondeada a 1,9806.

Se recompiló `practica_02.qmd` con Quarto en PDF y HTML. Se comprobaron los pasajes corregidos en las páginas 7 y 8 del PDF y en la sección correspondiente del HTML. Se regeneró el anexo HTML desde `anexo_ia.qmd`. La revisión personal del estudiante sigue pendiente.

## Revisión didáctica de la conclusión

Herramienta: OpenAI Codex. Modelo disponible en esta intervención: GPT-6.1 Terra. Esfuerzo de razonamiento: no disponible en la información de la sesión. No se atribuye al estudiante una revisión que aún no conste.

### Solicitud literal

```text
Leia AGENTS.md e revise somente a conclusão do exercício 4 da prática 2,
em practicas/practica_02/secciones/ejercicio_04.qmd.

A conclusão atual é correta, mas está pouco didática. Reescreva-a para que
o leitor consiga acompanhar esta sequência:

1. Os dois modelos atribuem maior probabilidade de vitória à estratégia
   de trocar.

2. Na simulação, a regressão logística estimou aproximadamente 33% de
   vitórias ao manter e 66% ao trocar. Esses valores se aproximam das
   probabilidades teóricas de 1/3 e 2/3.

3. Entre os métodos comparados, a regressão logística é mais adequada
   para estimar e interpretar a probabilidade de vitória segundo a estratégia.
   Ela permite interpretar também a odds ratio. Preserve a distinção entre
   odds ratio e razão de probabilidades.

4. A LDA pôde ser executada e atribuiu maior probabilidade de vitória à
   troca. Explique que a estratégia é binária e que, portanto, não satisfaz
   a hipótese clássica de normalidade das variáveis explicativas dentro dos
   grupos. Indique de forma precisa que as probabilidades da LDA diferiram
   das proporções observadas e das referências teóricas.

5. Explique por que trocar ganha com probabilidade 2/3 pelas regras do jogo:
   o apresentador conhece o prêmio e abre sempre uma porta vazia. A troca
   ganha quando a escolha inicial estava errada, o que ocorre em dois dos
   três casos possíveis.

Confira os números e as afirmações contra o script e os resultados já
gerados. Preserve o sentido da resolução e mantenha a conclusão concisa.
O código completo deve continuar disponível no projeto. A reorganização
do código e dos anexos no PDF será tratada na diagramação final.

Registre o prompt e a alteração no registro de IA do exercício 4,
identificando ferramenta, modelo e esforço efetivamente disponíveis.
Recompile os formatos existentes e confira a legibilidade da conclusão.
Informe os arquivos alterados e as verificações realizadas.
```

### Alteración y comprobaciones

Codex reescribió únicamente los párrafos de conclusión, siguiendo el orden solicitado. Contrastó las probabilidades logísticas 0,33245574 y 0,65847234, las probabilidades LDA 0,32082981 y 0,67025882, la OR 3,87130956 y la razón de probabilidades 1,980632 con los archivos de resultados existentes y el script. La explicación de la ventaja de cambiar se basa en las reglas del juego. Los cálculos proceden de la ejecución registrada previamente, no de una nueva simulación en esta intervención.

Se recompilaron el informe en PDF y HTML y el anexo en HTML. Codex inspeccionó la página 8 del PDF, donde la conclusión aparece completa y legible, y comprobó su presencia en el HTML. La revisión personal del estudiante sigue pendiente.
