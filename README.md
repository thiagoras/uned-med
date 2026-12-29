# Modelado Estadístico de Datos — UNED

Repositorio de trabajo de la asignatura Modelado Estadístico de Datos, curso 2026-2027. Las prácticas se redactan en Quarto y conservan por separado los scripts R, resultados obtenidos por ejecución real y registros académicos de utilización de IA.

## Organización

- `practicas/practica_01/enunciado.pdf`: enunciado de la práctica.
- `practicas/practica_01/practica_01.qmd`: documento principal; `secciones/` contiene una sección por ejercicio.
- `practicas/practica_01/ejercicio_*.R`: scripts y pruebas; `resultados/`: salidas y figuras; `ia/`: documentación académica de IA.
- `practicas/practica_02/`: enunciado, documento Quarto y secciones por ejercicio. Los seis ejercicios están desarrollados; la revisión personal y las transcripciones señaladas están pendientes.
- `materiales_originales/` dentro de cada práctica: copias de los enunciados con sus nombres originales. `enunciado.pdf` es la copia de referencia de trabajo.
- `practicas/practica_01/entrega/resultado.pdf`: PDF conservado de la carpeta original del estudiante; su presencia no acredita que se haya enviado.
- `apuntes/`, `ejemplos/`, `examenes/`: materiales complementarios.
- `_quarto.yml`: configuración del proyecto. `_output/`: informes generados, no versionados. `entorno_R.txt` conserva el entorno original de los resultados; `entorno_desarrollo.txt` registra las versiones comprobadas.

## Requisitos

R, Quarto, una distribución LaTeX con pdfLaTeX y Git. Versiones verificadas en este entorno: Ubuntu 24.04.5 x86_64, R 4.3.3, Git 2.43.0, Quarto 1.11.9, Pandoc 3.10.0 incluido en Quarto, TinyTeX 2026.12 / TeX Live 2026 y VS Code 1.131.0 con la extensión Quarto 1.140.0. Se necesitan los paquetes R `knitr` 1.45 y `rmarkdown` 2.25 para compilar; `MASS` 7.3-60.0.1 y `car` 3.1-2 están disponibles para los ejercicios que los requieran. El ejercicio 1 solo utiliza funciones de R base.

Para el PDF de la práctica 1 se usa pdfLaTeX; para la práctica 2 se usa XeLaTeX. Ambos requieren Babel con sus datos de español y los paquetes LaTeX requeridos por Quarto. Se desactiva la instalación automática de paquetes: si falta alguno, instalarlo mediante el administrador de la distribución LaTeX y consultar el error. En este entorno se utiliza `\\babelprovide` porque no está instalado `spanish.ldf`; el PDF emplea español a través de Babel y etiquetas de referencias en español. La configuración interna de Pandoc usa `lang: en` para evitar solicitar ese archivo; el HTML usa `lang: es`.

## Uso y reproducibilidad

```sh
git clone https://github.com/thiagoras/uned-med.git
cd uned-med
quarto check
quarto render practicas/practica_01/practica_01.qmd --to pdf
quarto render practicas/practica_01/practica_01.qmd --to html
quarto render practicas/practica_02/practica_02.qmd --to pdf
quarto render practicas/practica_02/practica_02.qmd --to html
```

Cada comando compila únicamente la práctica indicada. Los informes quedan en `_output/practicas/practica_01/` y `_output/practicas/practica_02/`, respectivamente. `quarto render --to pdf` o `quarto render --to html` compila ambas prácticas. El informe de la práctica 1 lee los resultados existentes: no ejecuta los experimentos al compilar. Desde la raíz del repositorio, para regenerar las salidas del ejercicio 1 y ejecutar las pruebas:

```sh
cd practicas/practica_01
Rscript ejercicio_01.R
Rscript ejercicio_01_test.R
```

La prueba ejecuta el script principal, por lo que también vuelve a generar sus resultados y figuras. Los scripts usan rutas relativas al directorio de la práctica; los scripts de los ejercicios 4 y 5 contienen sus respectivos análisis. Tras cambios en datos o scripts, revisar las salidas antes de generar de nuevo el informe. No se deben instalar dependencias en la carpeta del proyecto salvo que se elija expresamente hacerlo.

En un entorno aislado que no permita escribir en las cachés del usuario, se pueden usar directorios temporales escribibles, por ejemplo:

```sh
mkdir -p /tmp/med-cache /tmp/med-texmf-var /tmp/med-texmf-config
export XDG_CACHE_HOME=/tmp/med-cache TEXMFVAR=/tmp/med-texmf-var TEXMFCONFIG=/tmp/med-texmf-config
quarto check
quarto render --to pdf
quarto render --to html
```

Para reproducir el ejercicio 1 de la práctica 2, ejecutar desde la raíz del repositorio y en este orden. Los scripts regeneran sus archivos en `resultados/`; revise antes los resultados si desea conservar alguna versión anterior:

```sh
Rscript practicas/practica_02/ejercicio_01_simulacion.R
Rscript practicas/practica_02/ejercicio_01_modelo_linear.R
Rscript practicas/practica_02/ejercicio_01_modelo_quadratico.R
Rscript practicas/practica_02/ejercicio_01_diagnostico.R
```

El segundo script necesita los datos del primero; el tercero utiliza además las salidas del segundo, y el cuarto comprueba los coeficientes de ambos ajustes. Los ejercicios 2 a 6 son independientes. Para reproducirlos desde la raíz, se pueden ejecutar los siguientes comandos. Los ejercicios 4 y 5 requieren el paquete R `MASS`.

```sh
Rscript practicas/practica_02/ejercicio_02.R
Rscript practicas/practica_02/ejercicio_03.R
Rscript practicas/practica_02/ejercicio_04.R
Rscript practicas/practica_02/ejercicio_05.R
Rscript practicas/practica_02/ejercicio_06.R
```

El informe de la práctica 2 incorpora el resumen de IA, el código completo y los diálogos disponibles. Para PDF se requiere XeLaTeX y las fuentes DejaVu; se usa `listings` para dividir visualmente líneas extensas. El anexo independiente también puede generarse en HTML con los comandos siguientes.

```sh
quarto render practicas/practica_02/anexo_ia.qmd --to html
mkdir -p _output/practicas/practica_02
mv practicas/practica_02/anexo_ia.html _output/practicas/practica_02/anexo_ia.html
```

## Convenciones para las prácticas y la entrega

Cada práctica se organiza en `practicas/practica_NN/`. El enunciado de trabajo se llama `enunciado.pdf` y el documento principal, `practica_NN.qmd`, incluye una sección de `secciones/` por ejercicio. Los scripts R permanecen separados del texto; sus resultados y figuras se guardan en `resultados/`, y la documentación académica de IA en `ia/`. Los registros de versiones del entorno se conservan con la práctica a la que correspondan; los archivos `entorno_R.txt` y `entorno_desarrollo.txt` de la raíz documentan el entorno original de la práctica 1 y no prueban ejecuciones de otras prácticas.

Quarto genera informes de trabajo en `_output/`, directorio ignorado por Git que puede regenerarse. Cuando se prepare una entrega, conservar en `practicas/practica_NN/entrega/` los archivos concretos preparados o enviados, incluido el anexo de IA cuando corresponda. Indicar su estado real y no dar por enviado un archivo solo por estar en esa carpeta. Los enunciados originales se conservan en `materiales_originales/`; las copias normalizadas `enunciado.pdf` facilitan su localización.

## Uso de IA

ChatGPT Desktop puede utilizarse para explicaciones matemáticas, discusión y revisión; Codex puede ayudar con archivos, código, ejecución y validación. El estudiante debe trasladar al repositorio los prompts y respuestas relevantes de Desktop, ya que Codex no tiene acceso automático a esa conversación. El estudiante debe verificar los resultados y conservar los prompts y respuestas académicos pertinentes en `ia/`, distinguiéndolos de las tareas exclusivamente técnicas. El documento Quarto es la fuente principal; Google Docs queda fuera del flujo de trabajo. La entrega debe incluir el informe y el anexo independiente de IA, junto con las transcripciones pendientes que aporte el estudiante.

## Entrega candidata

El informe se genera a partir de Quarto. En `_output/practicas/practica_01/`, `practica_01_candidata.zip` reúne el PDF, el HTML autónomo, un anexo de IA en HTML y los seis registros originales en Markdown. Las referencias web son enlaces externos; los recursos de presentación y las fórmulas del informe HTML están incorporados. El profesorado debe recibir el anexo junto con el informe; antes de entregar, el estudiante debe revisar e incorporar las transcripciones de las consultas a ChatGPT identificadas como pendientes. Las rutas históricas dentro de diálogos conservados son informativas y pueden no estar disponibles.

El segundo entorno comunicado emplea Ubuntu 26.04.1 LTS, R 4.5.2, Git 2.53.0, VS Code 1.147.0, Codex CLI 0.171.0, knitr 1.51, rmarkdown 2.30, MASS 7.3-65 y car 3.1-5. Se comprobaron Quarto 1.11.9, Pandoc 3.10 y TinyTeX con TeX Live 2026 (pdfTeX 1.40.29). Las pruebas del ejercicio 1 se ejecutaron en ambas versiones de R; ello no acredita la ejecución de las simulaciones posteriores en ambos equipos.
