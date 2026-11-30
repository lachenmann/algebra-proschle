# Álgebra — Francisco W. Pröschle

Edición de estudio consolidada el 30 de noviembre de 2026. La fuente de trabajo es **LaTeX**. Abrir `algebra-proschle.tex` en TeXstudio y compilar con **XeLaTeX**, dos veces. No se necesita Obsidian, Pandoc ni Python.

## Documentos

| Archivo raíz | Contenido |
| --- | --- |
| `algebra-proschle.tex` | Libro activo: preliminares, capítulos I–II y soluciones al final de cada capítulo. |
| `expediente.tex` | Controles por página, decisiones editoriales, políticas y reservas históricas. |
| `antecedentes.tex` | Material del proyecto previo, incluido el capítulo III, conservado para cotejo. |

Las fuentes editables están en `texto/`, `soluciones/`, `figuras/` y `archivo-tex/`. El estilo común está en `estilo.tex`. Los tres PDF compilados acompañan a las fuentes.

## Compilar

Instalar una distribución completa de TeX Live, MacTeX o MiKTeX. En TeXstudio seleccionar XeLaTeX como compilador predeterminado y abrir uno de los tres archivos raíz. Las fuentes tipográficas se seleccionan entre TeX Gyre Pagella/DejaVu Serif y Latin Modern; están previstas alternativas en el estilo.

En terminal:

```sh
latexmk -xelatex -interaction=nonstopmode -halt-on-error algebra-proschle.tex
```

También se puede ejecutar `bash compilar.sh` o, en Windows, `./compilar.ps1`. Los scripts compilan los tres documentos y se detienen ante errores.

## Cobertura y autoridad

La entrega reúne 45 unidades de transcripción del reinicio desde el ejemplar físico Occidente 1997 y bloques de soluciones para 83 identificadores del capítulo I y 131 del II. El maestro histórico declara 44 unidades y 206 ejercicios; se conserva esa discrepancia. La presencia de 214 soluciones no constituye una nueva certificación matemática ni un cierre definitivo.

El reinicio del 2 de octubre excluyó el proyecto anterior como autoridad textual. Por eso el capítulo III permanece recuperado en `antecedentes.tex` y en sus módulos de `archivo-tex/resuelta/`, pendiente de cotejo con el testimonio físico antes de incorporarlo al libro activo. No se mezclan las dos familias de identificadores `PRO-ALG-…` y `PRO-ALG97-…`.

Las páginas impresas 36 y 37 se ordenan por su paginación; las capturas S0032 y S0031 conservan sus nombres originales. Las cuatro figuras son editables en TikZ: 1–2 recuperadas de la muestra, 3–4 reconstruidas a partir de las fichas semánticas y pendientes de cotejo visual.

## Continuar el trabajo

Editar directamente los `.tex`. Para una nueva página, añadir un módulo a `texto/` y su `\input` al archivo raíz. Mantener el texto fuente separado de las notas editoriales, soluciones nuevas y glosas. Registrar cotejos, variantes y cambios matemáticos en `control/` y en el expediente. No reconstruir lecturas dudosas sin evidencia ni cambiar estados históricos de verificación por haber compilado.

La instrucción del usuario del 30 de noviembre sustituye las reglas antiguas que exigían trabajar en Markdown o prohibían compilar durante el desarrollo. Esas reglas se conservan en el expediente como documentación histórica.

## Conservación y procedencia

`control/procedencia.json` relaciona las 184 notas recuperadas con sus módulos LaTeX y las huellas de sus textos de origen. `control/reparaciones-tipograficas.json` documenta la restauración de comandos dañados por caracteres de control. `control/registro-qa-historico.json` conserva el registro organizativo.

El paquete de entrega incluye `control/originales-recuperados.zip`: las 238 piezas recuperadas de ambos conjuntos, incluidas capturas, versiones y temporales, conservadas sin alterar. Es una copia de consulta histórica; no interviene en la compilación. Los originales de la bóveda no se modificaron. El repositorio publica los módulos LaTeX y los PDF; las capturas y paquetes históricos se conservan en la entrega descargable.

Esta migración no cambia licencias ni amplía los dictámenes anteriores sobre las distintas capas editoriales. Las políticas de fuente y sus reservas se conservan en el expediente.
