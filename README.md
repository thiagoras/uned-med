# Modelado Estadístico de Datos — UNED

Repositorio de trabajo de la asignatura Modelado Estadístico de Datos, curso 2026-2027. La práctica 1 se redacta en Quarto y conserva por separado los scripts R, resultados obtenidos por ejecución real y registros académicos de utilización de IA.

## Organización

- `practicas/practica_01/enunciado.pdf`: enunciado de la práctica.
- `practicas/practica_01/practica_01.qmd`: documento principal; `secciones/` contiene una sección por ejercicio.
- `practicas/practica_01/ejercicio_*.R`: scripts y pruebas; `resultados/`: salidas y figuras; `ia/`: documentación académica de IA.
- `apuntes/`, `ejemplos/`, `examenes/`: materiales complementarios.
- `_quarto.yml`: configuración del proyecto. `_output/`: informes generados, no versionados. `entorno_R.txt` conserva el entorno original de los resultados; `entorno_desarrollo.txt` registra las versiones comprobadas.

## Requisitos

R, Quarto, una distribución LaTeX con pdfLaTeX y Git. Versiones verificadas en este entorno: Ubuntu 24.04.5 x86_64, R 4.3.3, Git 2.43.0, Quarto 1.11.9, Pandoc 3.10.0 incluido en Quarto, TinyTeX 2026.12 / TeX Live 2026 y VS Code 1.131.0 con la extensión Quarto 1.140.0. Se necesitan los paquetes R `knitr` 1.45 y `rmarkdown` 2.25 para compilar; `MASS` 7.3-60.0.1 y `car` 3.1-2 están disponibles para los ejercicios que los requieran. El ejercicio 1 solo utiliza funciones de R base.

Para PDF se usa pdfLaTeX, Babel con sus datos de español y los paquetes LaTeX requeridos por Quarto. Se desactiva la instalación automática de paquetes: si falta alguno, instalarlo mediante el administrador de la distribución LaTeX y consultar el error. En este entorno se utiliza `\\babelprovide` porque no está instalado `spanish.ldf`; el PDF emplea español a través de Babel y etiquetas de referencias en español. La configuración interna de Pandoc usa `lang: en` para evitar solicitar ese archivo; el HTML usa `lang: es`.

## Uso y reproducibilidad

```sh
git clone https://github.com/thiagoras/uned-med.git
cd uned-med
quarto check
quarto render --to pdf
quarto render --to html
```

Los informes quedan en `_output/practicas/practica_01/practica_01.pdf` y `.html`. El informe lee los resultados existentes: no ejecuta los experimentos al compilar. Desde la raíz del repositorio, para regenerar las salidas del ejercicio 1 y ejecutar las pruebas:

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

## Uso de IA

ChatGPT puede utilizarse para discutir y revisar el contenido; Codex puede ayudar con archivos y ejecución. El estudiante debe verificar los resultados y conservar los prompts y respuestas académicos pertinentes en `ia/`, distinguiéndolos de las tareas exclusivamente técnicas. El documento Quarto es la fuente principal; Google Docs queda fuera del flujo de trabajo. La entrega debe incluir el informe y el anexo independiente de IA, junto con las transcripciones pendientes que aporte el estudiante.

## Entrega candidata

El informe se genera a partir de Quarto. En `_output/practicas/practica_01/`, `practica_01_candidata.zip` reúne el PDF, el HTML autónomo, un anexo de IA en HTML y los seis registros originales en Markdown. Las referencias web son enlaces externos; los recursos de presentación y las fórmulas del informe HTML están incorporados. El profesorado debe recibir el anexo junto con el informe; antes de entregar, el estudiante debe revisar e incorporar las transcripciones de las consultas a ChatGPT identificadas como pendientes. Las rutas históricas dentro de diálogos conservados son informativas y pueden no estar disponibles.

El segundo entorno comunicado emplea Ubuntu 26.04.1 LTS, R 4.5.2, Git 2.53.0, VS Code 1.147.0, Codex CLI 0.171.0, knitr 1.51, rmarkdown 2.30, MASS 7.3-65 y car 3.1-5. Se comprobaron Quarto 1.11.9, Pandoc 3.10 y TinyTeX con TeX Live 2026 (pdfTeX 1.40.29). Las pruebas del ejercicio 1 se ejecutaron en ambas versiones de R; ello no acredita la ejecución de las simulaciones posteriores en ambos equipos.
