# Registro de utilización de inteligencia artificial: ejercicio 1

## Herramienta y alcance

- Herramienta: OpenAI Codex.
- Modelo: GPT-6.1 Terra.
- Esfuerzo de razonamiento: Medium.
- Fuente de identificación del modelo y esfuerzo: configuración comunicada por el estudiante.
- Alcance inicial: únicamente simulación de datos; la segunda etapa, documentada más abajo, añade un ajuste lineal preliminar.

## Prompt del estudiante

```text
Leia AGENTS.md e o enunciado da prática 2. Trabalhe apenas no exercício 1,
na etapa inicial de simulação dos dados. Ainda não ajuste modelos.

Crie um script em R base que simule 30000 pacotes Wi-Fi, com:

- distância entre cliente e ponto de acesso variando entre 1 e 30 metros;
- resultado binário Y, sendo 1 = pacote recebido e 0 = pacote perdido;
- probabilidade de recebimento definida como função da distância;
- uma relação não linear entre distância e logit da probabilidade, para
  permitir investigar posteriormente um modelo linear e outro quadrático;
- probabilidade de recebimento decrescente ao longo das distâncias simuladas;
- semente aleatória explícita e comentários em espanhol.

Considere cada linha como um pacote com resultado independente condicionado
à distância e explique que essa é uma simplificação de uma rede real.

Execute o script e salve os dados simulados em resultados/. Apresente um
resumo com as primeiras linhas, a proporção geral de recebimento e perda e
um resumo por faixas de distância. Verifique se as probabilidades estão entre
0 e 1 e se Y contém apenas 0 e 1. Não invente resultados.

Explique a equação usada e cada parte do código de forma acessível a um
iniciante. Registre o prompt, o modelo e esforço de IA efetivamente
disponíveis, a resposta relevante, as decisões e a execução no registro de
IA do exercício. Se o modelo ou esforço não estiver disponível, indique isso.
Não atribua ao estudante uma validação que ele ainda não realizou.
```

## Propuesta y respuesta relevante de Codex

Se simularon distancias uniformes entre 1 y 30 metros y, para cada paquete, una variable Bernoulli independiente condicionada a la distancia. Se eligió logit(p) = 3 - 0,08 d - 0,004 d²; la función logística convierte este valor en una probabilidad. Su derivada respecto a d es -0,08 - 0,008 d, negativa en todo el intervalo, de modo que la probabilidad decrece. La curvatura es deliberada y los coeficientes son hipotéticos, sin calibración con datos reales. La independencia condicionada simplifica la red real.

El script usa `set.seed` para reproducir la secuencia aleatoria; `runif` para las distancias; operaciones vectorizadas y `plogis` para calcular el logit y la probabilidad; `rbinom` para obtener los ceros y unos; y `data.frame` para reunir las columnas. `stopifnot` interrumpe la ejecución si falla alguna comprobación, incluido el orden decreciente de las probabilidades. `cut` forma intervalos, y `lapply` calcula los conteos y proporciones por franja. `write.csv` y `writeLines` guardan los datos y resúmenes; el script se ejecuta desde la raíz del repositorio. Las probabilidades guardadas son las probabilidades verdaderas usadas en la simulación, no estimaciones ajustadas a los resultados.

## Cambios y ejecución real

- Se creó `practicas/practica_02/ejercicio_01_simulacion.R` en R base, con semilla 20261229. Se añadió la descripción de la simulación a la sección Quarto del ejercicio 1.
- Se ejecutó desde la raíz `Rscript practicas/practica_02/ejercicio_01_simulacion.R`, con R 4.3.3. Se generaron `resultados/ejercicio_01_datos.csv`, `resultados/ejercicio_01_resumen_distancia.csv` y `resultados/ejercicio_01_resumen.txt`.
- La ejecución produjo 30 000 filas, proporción recibida 0,5965667 y perdida 0,4034333. El rango observado de probabilidades fue 0,04742796 a 0,9486276; los únicos valores observados de Y fueron 0 y 1. Las comprobaciones programadas de rango, valores binarios y monotonía finalizaron sin error. Las primeras filas y los resúmenes exactos constan en el archivo de texto generado.
- Codex realizó la ejecución y las comprobaciones indicadas. No consta todavía una validación independiente por el estudiante. La simulación, el ajuste posterior y la interpretación deben revisarse antes de la entrega.

## Corrección de la identificación del modelo

El estudiante indicó: «o modelo é GPT-6.1 Terra medium». Se actualizó la identificación anterior (GPT-6; esfuerzo no disponible) con la configuración comunicada por el estudiante.

## Segunda etapa: prompt del estudiante

```text
Leia o AGENTS.md, o enunciado da prática 2 e os arquivos existentes do
exercício 1, incluindo o script de simulação e seu registro de IA.

Trabalhe somente na próxima etapa do exercício 1: ajustar e examinar um
primeiro modelo de regressão logística com relação linear entre a distância
e o logit da probabilidade de recebimento.

1. Leia os dados já gerados em
   practicas/practica_02/resultados/ejercicio_01_datos.csv.
   Inspecione os nomes e tipos reais das colunas antes de escrever o ajuste.

2. Ajuste, em R base, um modelo glm com família binomial e ligação logit,
   usando como resposta o resultado observado do pacote e como única variável
   explicativa a distância. A codificação é 1 = recebido e 0 = perdido.
   Não use a coluna de probabilidade verdadeira como variável explicativa.

3. Crie um script separado do script de simulação e execute-o. Preserve os
   dados existentes. Salve em resultados/:
   - o resumo do modelo e os coeficientes estimados;
   - as odds ratios obtidas ao exponenciar os coeficientes;
   - probabilidades estimadas de recebimento e perda para algumas distâncias
     ilustrativas dentro do intervalo de dados;
   - para essas mesmas distâncias, uma comparação com as probabilidades
     verdadeiras usadas na simulação, identificadas claramente como tal.

4. Explique em português, para um estudante iniciante, o significado do
   intercepto, do coeficiente da distância e da odds ratio por metro.
   Observe que o intercepto corresponde à distância zero, fora do intervalo
   simulado. Diferencie mudanças nas odds de mudanças na probabilidade.

5. Identifique claramente o modelo como preliminar. A simulação foi gerada
   com um termo quadrático no logit, mas este primeiro ajuste contém apenas
   o termo linear. Ainda não ajuste o modelo quadrático e não apresente o
   modelo linear como solução final.

6. Verifique se o ajuste convergiu e se as probabilidades estimadas estão
   entre 0 e 1. Apresente somente resultados efetivamente obtidos na execução.
   Não atribua ao estudante uma revisão ou validação que ele ainda não fez.

7. Registre o prompt, a ferramenta, o modelo e o esforço efetivamente
   informados ou disponíveis, as decisões, as respostas relevantes e a
   execução no registro de IA do exercício. Se alguma identificação não
   estiver disponível, indique isso. Atualize o relatório em espanhol de
   acordo com a estrutura existente e compile o PDF.
```

## Segunda etapa: propuesta, decisiones y ejecución

Se utilizó OpenAI Codex. En la conversación, el estudiante informó previamente de la configuración GPT-6.1 Terra y esfuerzo Medium; no se dispone de una identificación independiente más precisa de la configuración efectiva de esta etapa.

Se inspeccionó el CSV antes del ajuste: 30 000 filas, `distancia_m` y `probabilidad` numéricas y `Y` entera. Se creó `ejercicio_01_modelo_linear.R`, separado de la simulación; ajusta `glm(Y ~ distancia_m, family = binomial(link = "logit"))` en R base. La columna `probabilidad` no se usa en el ajuste. Para comparar se aplicó en siete distancias interiores la ecuación verdadera conocida de la simulación; esta información no es una estimación a partir de los resultados observados y no interviene en el ajuste.

El intercepto es el logaritmo de las odds estimadas en distancia cero, fuera del rango observado. El coeficiente de la distancia es la variación del logit por metro; su exponencial es el factor multiplicador de las odds por metro. Una reducción porcentual en las odds no equivale a una reducción porcentual fija en la probabilidad. El término cuadrático que generó los datos no se ha ajustado; el modelo lineal es preliminar y las comparaciones puntuales no sustituyen un diagnóstico completo.

Se ejecutó `Rscript practicas/practica_02/ejercicio_01_modelo_linear.R` desde la raíz con R 4.3.3. La convergencia fue `TRUE`; las probabilidades ajustadas oscilaron entre 0,08435515 y 0,974677 y se verificó que todas fueran finitas y estuvieran en [0,1]. Los coeficientes fueron 3,85870328 y -0,20811087; sus exponenciales fueron 47,40384201 y 0,81211699. Se conservaron el resumen, los coeficientes con odds ratios y las predicciones con probabilidades verdaderas en `resultados/`. La suma SHA-256 del CSV de datos se comprobó antes y después del ajuste y permaneció igual. Codex realizó estas comprobaciones; no consta una revisión independiente por el estudiante.

El PDF de la práctica 2 se compiló correctamente con `quarto render practicas/practica_02/practica_02.qmd --to pdf` tras actualizar la sección del ejercicio.

## Tercera etapa: prompt del estudiante

```text
Preserve os dados e os resultados do primeiro modelo.

Ajuste um segundo modelo de regressão logística com família binomial e
ligação logit. Use o resultado observado do pacote como resposta, a distância
como variável explicativa e inclua também o termo quadrático da distância.

Use os dados já simulados. Não use a coluna de probabilidade verdadeira como
variável explicativa. Crie um script separado ou amplie o script de ajuste
existente, conforme a organização do projeto.

Execute o ajuste e registre:

- convergência e resumo do modelo;
- coeficientes estimados;
- probabilidades estimadas de recebimento e perda para as mesmas distâncias
  usadas na comparação anterior;
- uma tabela comparando as previsões do modelo linear, do modelo quadrático
  e as probabilidades verdadeiras da simulação;
- uma comparação gráfica das duas curvas de probabilidade estimadas com a
  curva verdadeira da simulação.

Identifique a curva verdadeira como informação disponível apenas porque os
dados são simulados. Não conclua que o modelo está validado somente por sua
proximidade com essa curva.

Verifique se as probabilidades estimadas estão entre 0 e 1 e relate qualquer
aviso do ajuste. Apresente apenas resultados obtidos por execução real.
Ainda não declare o modelo final nem substitua a análise de resíduos por
essa comparação.

Atualize a seção acadêmica e o registro de IA conforme as
instruções do projeto, incluindo o prompt, identificação disponível do
modelo e esforço, decisões e execução. Compile o PDF e informe os arquivos criados ou
alterados.
```

## Tercera etapa: decisiones, respuesta relevante y ejecución

Herramienta: OpenAI Codex. El estudiante informó previamente de GPT-6.1 Terra y esfuerzo Medium; no se dispone de confirmación independiente de la configuración efectiva de esta etapa. Se creó el script separado `ejercicio_01_modelo_quadratico.R`, que lee los datos y los resultados ya guardados del modelo lineal. Ajusta `glm(Y ~ distancia_m + I(distancia_m^2), family = binomial(link = "logit"))`; la columna de probabilidad verdadera no interviene en el ajuste. Las comparaciones usan las mismas siete distancias y la fórmula conocida de generación; se conoce la verdad solo porque se simularon los datos. Para la curva lineal se usan sus coeficientes previamente guardados. Los ajustes siguen siendo preliminares: la cercanía a la curva verdadera no acredita validación ni reemplaza el diagnóstico de residuos.

Se ejecutó `Rscript practicas/practica_02/ejercicio_01_modelo_quadratico.R` desde la raíz con R 4.3.3. El ajuste convergió en cinco iteraciones y no emitió avisos. Los coeficientes estimados fueron 3,0042583166, −0,0822847893 y −0,0038605308; las probabilidades ajustadas variaron entre 0,05027246 y 0,9487304, con comprobaciones de finitud y pertenencia a [0,1]. Se guardaron el resumen, los coeficientes, la tabla comparativa de recepción y pérdida y la figura en `resultados/`. Las sumas SHA-256 de los datos y de los tres archivos de resultados del modelo lineal coincidieron antes y después del ajuste. Estas comprobaciones las realizó Codex; no consta todavía una revisión independiente por el estudiante.

El PDF de la práctica 2 se compiló correctamente mediante `quarto render practicas/practica_02/practica_02.qmd --to pdf`.
