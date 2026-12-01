# Plantilla en Typst

Esta carpeta contiene una adaptación a [Typst](https://typst.app/) de la
plantilla de LaTeX de las Jornadas Técnicas del GUL, usando
[Touying](https://github.com/touying-typ/touying) para la gestión de
diapositivas.

El tema es una traducción del tema `Simple` de Beamer incluido en
[`../latex/beamerthemesimple.sty`](../latex/beamerthemesimple.sty),
originalmente creado por Facundo Muñoz:
<https://github.com/famuvie/beamerthemesimple>.

## Qué se proporciona

- `jornadas-theme.typ`: el tema de Touying que da forma a las presentaciones
  (el equivalente a `beamerthemesimple.sty`).
- `presentacion.typ`: la plantilla que deben usar los ponentes.
- `demo.typ`: un documento de ejemplo que muestra la sintaxis básica para
  crear diapositivas.
- `demo.pdf`: el PDF generado a partir de `demo.typ`.
- `img/gul-logo-tr.png`: logo con fondo transparente para el pie de página.
- `img/gul-logo.svg`: logo para la portada y el fondo. Puedes usar este
  directorio para las imágenes de tu presentación.

Para preparar tu presentación tan solo necesitas `jornadas-theme.typ`,
`presentacion.typ` (puedes renombrarlo), `img/gul-logo-tr.png` y
`img/gul-logo.svg`.

## Requerimientos

- [Typst](https://typst.app/) 0.15 o superior. La plantilla se ha probado con
  Typst 0.15.1.
- El paquete [`touying`](https://typst.app/universe/package/touying) 0.6.1.
- El paquete [`codly`](https://typst.app/universe/package/codly) 2.0.0 para
  los bloques de código.

Typst descarga los paquetes automáticamente la primera vez que compilas.

## Fuentes

El tema usa `CMU Sans Serif` para el texto y `DejaVu Sans Mono` para el código.
Para que la presentación se vea como la plantilla de LaTeX, instala la familia
CMU (Computer Modern Unicode):

<https://www.1001fonts.com/cmu-font.html>

Después puedes elegir la variante concreta con `text-font` y `code-font`, por
ejemplo:

```typst
#show: jornadas-theme.with(
  // ...
  text-font: "CMU Sans Serif",
  code-font: "CMU Typewriter Text",
)
```

Si alguna de las fuentes indicadas no está instalada, el tema usa
automáticamente las fuentes por defecto de Typst: `Libertinus Serif` para el
texto y `DejaVu Sans Mono` para el código.

## Cómo utilizar la plantilla

Abre `presentacion.typ` y modifica los datos de la portada. Los logos se
definen una sola vez y se reutilizan en toda la presentación: el PNG
transparente para el pie y el SVG para la portada y el fondo.

```typst
#let footer-logo = "img/gul-logo-tr.png"
#let background-logo = "img/gul-logo.svg"

#show: jornadas-theme.with(
  title: [Tu título],
  subtitle: [Tu subtítulo],
  author: [Tu nombre],
  socials: "@TuUsuario",
  institution: [#edicion Jornadas Técnicas del GUL],
  date: fecha,
  footer-logo: footer-logo,
  background-logo: background-logo,
)
```

`socials` admite texto o cualquier contenido de Typst. Por ejemplo, para
mostrar un enlace:

```typst
socials: link("https://twitter.com/TuUsuario")[@TuUsuario],
```

Para varios autores, pasa una lista:

```typst
author: ([Nombre 1], [Nombre 2]),
```

Después, escribe tus diapositivas usando encabezados:

- `= Sección` crea una diapositiva de sección y añade la sección a la tabla
  de contenidos.
- `== Título de la diapositiva` crea una nueva diapositiva con ese título.
- El contenido que escribas debajo del encabezado es el cuerpo de la
  diapositiva.

```typst
= Introducción

== Primera diapositiva

Esto es un párrafo normal.

- Un elemento de una lista
- Otro elemento

== Segunda diapositiva

#gul-block[Título del bloque][
  Contenido del bloque.
]

#gul-block(subtitle: [Subtítulo opcional])[Título del bloque][
  Contenido del bloque con subtítulo.
]
```

La portada se genera con `#title-slide()` y la tabla de contenidos con
`#outline-slide()`:

```typst
#title-slide()
#outline-slide()
```

## Compilar la presentación

Desde esta carpeta:

```console
$ typst compile presentacion.typ
```

El PDF se generará junto al fichero fuente con el nombre
`presentacion.pdf`. También puedes usar `typst watch presentacion.typ` para
que se recompile automáticamente cada vez que guardes cambios.

Para generar la demo:

```console
$ typst compile demo.typ
```

## Formato y opciones

- La plantilla usa por defecto una relación de aspecto 4:3, igual que la
  versión de LaTeX. Para usar 16:9, añade `aspect-ratio: "16-9"` a la llamada
  de `jornadas-theme.with(...)`.
- Puedes cambiar el título corto que aparece en el pie de página con
  `short-title: [Otro título]`.
- Puedes cambiar la fuente del texto normal y la de los bloques de código:

  ```typst
  #show: jornadas-theme.with(
    // ...
    text-font: "Libertinus Serif",
    code-font: "Liberation Mono",
  )
  ```

- Para añadir una marca de agua opcional, pasa una imagen al tema:

  ```typst
  #show: jornadas-theme.with(
    // ...
    watermark: image(background-logo, height: 8cm),
  )
  ```

- Para escribir código, usa bloques de código normales de Typst:

  ````typst
  ```python
  for i in range(1, 5):
    print(i)
  ```
  ````

  El tema usa [Codly](https://typst.app/universe/package/codly) para los
  listados: resaltado de sintaxis, números de línea y etiqueta del lenguaje.

## Personalización avanzada

Las opciones anteriores cubren el uso habitual de la plantilla. Si necesitas
ajustar alguna configuración de Touying, puedes pasarla en `extra-configs`.
Se aplica al final, por lo que tiene prioridad sobre la configuración del tema:

```typst
#show: jornadas-theme.with(
  // ...
  extra-configs: (
    config-colors(primary: blue),
  ),
)
```

## Diferencias con la versión de LaTeX

La estructura es equivalente, pero en Typst cada diapositiva se crea con un
encabezado de nivel 2 (`==`), no con un entorno `frame`. Además, cada sección
(`=`) genera una diapositiva divisoria centrada, algo que no hacía `\section`
en LaTeX. Por eso la tabla de contenidos muestra los títulos de las
diapositivas directamente, en lugar de agruparlos en subsecciones como hacía
`\subsection` en LaTeX.
