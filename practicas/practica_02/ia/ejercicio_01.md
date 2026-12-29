# Registro de utilización de inteligencia artificial: ejercicio 1

## Herramienta y alcance

- Herramienta: OpenAI Codex.
- Modelo: GPT-6.1 Terra.
- Esfuerzo de razonamiento: Medium.
- Fuente de identificación del modelo y esfuerzo: configuración comunicada por el estudiante.
- Alcance: únicamente simulación inicial de datos; no se ajustaron modelos.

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
