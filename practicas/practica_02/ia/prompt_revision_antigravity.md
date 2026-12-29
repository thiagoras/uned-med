## Solicitud de revisión enviada a Antigravity

Texto facilitado por el estudiante, en su idioma original:

```text
Faça uma revisão independente do exercício 1 da prática 2 da disciplina
Modelado Estadístico de Datos da UNED.

A raiz do projeto é:

  /home/thiago/edu/uned/med

O projeto está organizado para reunir várias práticas:

- AGENTS.md contém as orientações gerais de trabalho.
- README.md descreve o projeto e seu uso.
- _quarto.yml contém a configuração de geração dos documentos.
- practicas/practica_01/ contém a prática anterior, disponível como
  referência de organização e apresentação.
- practicas/practica_02/ contém a prática que está sendo desenvolvida.
- practicas/practica_02/secciones/ contém as seções do relatório.
- practicas/practica_02/resultados/ contém dados, tabelas e gráficos gerados.
- practicas/practica_02/ia/ contém o registro de utilização de IA.

Comece lendo AGENTS.md e identificando o enunciado da prática 2 na estrutura
atual. Confira os nomes e caminhos existentes antes de acessá-los.

O exercício 1 da prática 2 pede que sejam gerados dados em R aos quais se
possa aplicar regressão logística. Os dados devem ilustrar a importância de
uma estratégia adequada de modelagem. É necessário apresentar um modelo
final e realizar uma análise gráfica e numérica dos resíduos desse modelo.

Os arquivos relacionados ao exercício incluem:

- practicas/practica_02/secciones/ejercicio_01.qmd
- practicas/practica_02/ia/ejercicio_01.md
- practicas/practica_02/ejercicio_01_simulacion.R
- practicas/practica_02/ejercicio_01_modelo_linear.R
- practicas/practica_02/ejercicio_01_modelo_quadratico.R
- practicas/practica_02/ejercicio_01_diagnostico.R
- arquivos com prefixo ejercicio_01_ em practicas/practica_02/resultados/

Os nomes acima refletem o estado conhecido do projeto. Confirme se continuam
válidos e identifique outros arquivos relevantes.

Contexto do exercício:

- Foram simulados 30.000 pacotes Wi-Fi.
- A distância entre cliente e ponto de acesso é a variável explicativa.
- A resposta é binária: 1 = pacote recebido e 0 = pacote perdido.
- O cenário é hipotético, na faixa de 5 GHz, em ambiente interno, sem
  paredes entre cliente e ponto de acesso e sem interferência de outras
  redes na simulação.
- A probabilidade de recebimento foi gerada como função da distância,
  usando um termo quadrático no logit.
- Foram ajustados um modelo linear e um modelo quadrático no logit.
- O modelo quadrático foi proposto como modelo final.
- A probabilidade usada para gerar os dados é conhecida porque se trata
  de uma simulação. Ela é usada para comparação, não como variável
  explicativa no ajuste.

Faça uma revisão independente, sem modificar os arquivos do projeto.

Verifique:

1. Se a descrição do cenário e da simulação corresponde ao que o código
   realmente executa, sem atribuir ao exemplo propriedades de um modelo
   físico de propagação que não foram implementadas.

2. Se os dados, os ajustes e os diagnósticos são reproduzíveis a partir
   dos scripts existentes. Se puder executá-los, informe exatamente o que
   executou e quais resultados verificou. Evite sobrescrever os resultados
   do projeto durante a revisão.

3. Se as fórmulas, os coeficientes e as interpretações dos modelos estão
   corretos, incluindo a distinção entre probabilidade, odds e odds ratio.

4. Se a comparação dos modelos e a escolha do modelo final são sustentadas
   pelos resultados. Examine a comparação de deviances, as diferenças nas
   previsões e a comparação por faixas de distância.

5. Se a análise gráfica e numérica dos resíduos do modelo final atende
   à rubrica. Examine os resíduos individuais, os resumos numéricos e os
   gráficos por faixas. Diferencie características esperadas de resíduos
   binários de padrões que possam indicar problemas.

6. Se a análise de influência usa e interpreta adequadamente as medidas e
   os limiares exploratórios. Verifique se há alguma limitação relevante
   não reconhecida, incluindo a ausência ou presença de uma análise de
   sensibilidade.

7. Se os gráficos e as tabelas têm títulos, eixos, unidades, legendas e
   valores coerentes com os scripts e com o texto do relatório.

8. Se as limitações estão adequadamente descritas, incluindo a independência
   entre pacotes condicionada à distância e a ausência de validação com
   medições reais.

9. Se o registro de IA documenta os usos relevantes de acordo com o
   enunciado e com as instruções do projeto.

Apresente os achados por prioridade. Para cada problema, indique o arquivo
e o trecho relevante, explique sua importância e proponha uma correção.
Diferencie erros estatísticos, problemas de reprodutibilidade e sugestões
de apresentação.

Informe também o que você verificou efetivamente, o que não conseguiu
verificar e quaisquer hipóteses necessárias. Identifique a ferramenta, o
modelo e o esforço de raciocínio quando essa informação estiver disponível.
```
