// Tema de Touying para las Jornadas Técnicas del GUL
//
// Adaptación a Typst del tema `beamerthemesimple.sty` de LaTeX,
// originalmente basado en el tema `Simple` de Facundo Muñoz:
// https://github.com/famuvie/beamerthemesimple
//
// Jorge Saghin <zana@sdx14.net>
//
// Uso:
//   #import "jornadas-theme.typ": *
//   #show: jornadas-theme.with(
//     title: [Mi charla],
//     author: [Mi nombre],
//     institution: [XXXV Jornadas Técnicas del GUL],
//     date: [Abril 2023],
//   )
//   #title-slide()
//   = Sección
//   == Primera diapositiva
//   Contenido...

#import "@preview/touying:0.6.1": *
#import "@preview/codly:2.0.0" as codly

// ---------------------------------------------------------------------------
// Paleta de colores (la misma que usa la plantilla de LaTeX)
// ---------------------------------------------------------------------------
#let gul-dark = rgb("#515151") // gris oscuro (destacado)
#let gul-normal = rgb("#797979") // gris medio (texto normal)
#let gul-light = rgb("#e6e6e6") // gris claro (fondo de bloques)
#let gul-logo-gray = rgb("#8E8E8E") // gris del logo

// Medidas del tema
#let gul-margin = 25pt
#let footer-gen-height = 22pt
#let footer-gen-size = 15pt
#let gul-body-size = 24pt
#let gul-title-size = 31.5pt

// Tipografía por defecto
#let gul-text-font = "CMU Sans Serif"
#let gul-code-font = "DejaVu Sans Mono"

// Fuentes de reserva si las anteriores no están instaladas
#let gul-fallback-font = "Libertinus Serif"
#let gul-fallback-code-font = "DejaVu Sans Mono"

// Devuelve una lista de fuentes con la fuente de reserva al final.
#let with-font-fallback(font, fallback) = if type(font) == array {
  font + (fallback,)
} else {
  (font, fallback)
}

// ---------------------------------------------------------------------------
// Utilidades
// ---------------------------------------------------------------------------
// Simula una imagen semitransparente sobre fondo blanco (Typst no permite
// aplicar opacidad directamente a una imagen).
#let obj-fade(content, opacity: 30%) = context {
  let size = measure(content)
  box(width: size.width, height: size.height, {
    content
    place(
      center + horizon,
      rect(
        width: size.width,
        height: size.height,
        fill: rgb(255, 255, 255, 100% - opacity),
      ),
    )
  })
}

// ---------------------------------------------------------------------------
// Pie de página
// ---------------------------------------------------------------------------
#let footer-gen(self) = {
  let info = self.info
  let short-title = if info.short-title == auto { info.title } else { info.short-title }
  set text(size: footer-gen-size, fill: gul-light)
  block(
    width: 100%,
    height: footer-gen-height,
    fill: gul-logo-gray,
    {
      grid(
        columns: (4.3%, 36.7%, 49%, 10%),
        rows: (footer-gen-height,),
        inset: 0pt,
        align: (
          left + horizon,
          center + horizon,
          center + horizon,
          right + horizon,
        ),
        // Logo del pie, pegado al borde izquierdo
        if info.footer-logo != none {
          box(
            width: 100%,
            height: 100%,
            clip: true,
            align(left + horizon, image(info.footer-logo, height: footer-gen-height + 1pt)),
          )
        },
        // Nombre de las jornadas
        block(width: 100%, height: 100%, align(center + horizon, info.institution)),
        // Título corto de la presentación
        block(width: 100%, height: 100%, align(center + horizon, short-title)),
        // Número de diapositiva
        block(
          width: 100%,
          height: 100%,
          align(right + horizon, pad(right: 0.8em, context {
            utils.slide-counter.display() + " / " + utils.last-slide-number
          })),
        ),
      )
    },
  )
}

// ---------------------------------------------------------------------------
// Diapositiva normal
// ---------------------------------------------------------------------------
// Título de la diapositiva actual (el encabezado de nivel 2).
#let current-slide-title(self) = {
  let heading = utils.display-current-heading(level: 2, depth: self.slide-level)
  if heading == none {
    none
  } else {
    block(
      width: 100%,
      above: 0pt,
      below: 0.55em,
      text(size: 1.3em, weight: "bold", fill: gul-dark, heading),
    )
  }
}

// Distribución por defecto: el título arriba y el contenido centrado en el
// espacio restante.
#let default-slide-composer(self) = (..bodies) => {
  block(
    width: 100%,
    height: 100%,
    grid(
      columns: (1fr,),
      rows: (auto, 1fr),
      gutter: 0pt,
      current-slide-title(self),
      align(left + horizon, components.side-by-side(..bodies)),
    ),
  )
}

/// Crea una diapositiva normal.
///
/// - config (dictionary): Configuración adicional de Touying para esta
///   diapositiva.
/// - repeat (int, auto): Número de subdiapositivas.
/// - setting (function): Ajustes que se aplican al contenido.
/// - composer (function, auto): Distribución del contenido. Si se deja en
///   `auto`, se usa la distribución del tema.
/// - bodies (content): Contenido de la diapositiva.
#let slide(
  config: (:),
  repeat: auto,
  setting: body => body,
  composer: auto,
  ..bodies,
) = touying-slide-wrapper(self => {
  let layout = if composer == auto { default-slide-composer(self) } else { composer }
  touying-slide(
    self: self,
    config: config,
    repeat: repeat,
    setting: setting,
    composer: layout,
    ..bodies,
  )
})

// ---------------------------------------------------------------------------
// Diapositiva de sección
// ---------------------------------------------------------------------------
// Separa visualmente las secciones. El título `=` se muestra centrado y, si
// la sección tiene contenido propio, también se muestra debajo.
#let section-slide(config: (:), body) = slide(
  config: config,
  composer: (..bodies) => align(center + horizon, components.side-by-side(..bodies)),
  {
    set align(center)
    text(
      size: 1.8em,
      weight: "bold",
      fill: gul-dark,
      utils.display-current-heading(level: 1, depth: 1),
    )
    if body != none and body != [] {
      v(0.7em)
      text(size: 1.1em, fill: gul-normal, body)
    }
  },
)

// ---------------------------------------------------------------------------
// Tabla de contenidos
// ---------------------------------------------------------------------------
// Crea una diapositiva con la tabla de contenidos. El encabezado no aparece
// en la propia tabla de contenidos.
#let outline-slide(title: [Tabla de contenidos], indent: 1.2em) = {
  heading(depth: 2, outlined: false, title)
  outline(title: none, indent: indent)
}

// ---------------------------------------------------------------------------
// Portada
// ---------------------------------------------------------------------------
#let title-slide(config: (:), body: none) = touying-slide-wrapper(self => {
  let info = self.info
  self = utils.merge-dicts(
    self,
    config-page(margin: 0pt, header: none, footer: none),
    config-common(freeze-slide-counter: true),
  )
  touying-slide(self: self, config: config, {
    set align(center)
    set text(size: gul-body-size)
    layout(size => {
      // Logo de fondo, semitransparente
      if info.background-logo != none {
        place(
          center + horizon,
          obj-fade(image(info.background-logo, height: size.height * 72%, width: auto), opacity: 30%),
        )
      }
      // Texto de la portada
      block(
        width: size.width,
        height: size.height,
        align(center + horizon, {
          set par(justify: false, leading: 0.65em)
          text(size: gul-title-size, weight: "bold", fill: gul-dark, info.title)
          linebreak()
          if info.subtitle != none and info.subtitle != [] {
            text(size: gul-body-size, fill: gul-dark, info.subtitle)
            linebreak()
          }
          v(0.9em)
          if info.author != none and info.author != [] {
            text(fill: gul-normal, info.author)
            linebreak()
          }
          if info.socials != none and info.socials != [] {
            text(fill: gul-normal, info.socials)
            linebreak()
          }
          v(0.6em)
          if info.institution != none and info.institution != [] {
            text(fill: gul-normal, info.institution)
            linebreak()
          }
          if info.date != none and info.date != [] {
            text(fill: gul-normal, info.date)
            linebreak()
          }
          if info.url != none and info.url != "" {
            link("https://gul.uc3m.es")[#text(fill: gul-normal)[#info.url]]
          }
          body
        }),
      )
    })
  })
})

// ---------------------------------------------------------------------------
// Bloques
// ---------------------------------------------------------------------------
// #gul-block(subtitle: [Subtítulo])[Título][Contenido del bloque]
// #gul-block[Un título opcional][Contenido del bloque]
// #gul-block[Contenido del bloque sin título]
#let gul-block(subtitle: none, ..args) = {
  let args = args.pos()
  let title = if args.len() > 1 { args.first() } else { none }
  let body = args.last()
  block(
    width: 100%,
    fill: gul-light,
    radius: 4pt,
    inset: (x: 0.8em, y: 0.6em),
    above: 0pt,
    below: 0pt,
    {
      set text(fill: gul-normal)
      if title != none and title != [] {
        text(weight: "bold", fill: gul-dark, title)
        v(0.25em)
      }
      if subtitle != none and subtitle != [] {
        text(size: 0.8em, fill: gul-normal, subtitle)
        v(0.55em)
      } else if title != none and title != [] {
        v(0.1em)
      }
      body
    },
  )
}

// ---------------------------------------------------------------------------
// Estilos comunes a todas las diapositivas
// ---------------------------------------------------------------------------
// Agrupa la tipografía y los estilos de los elementos que aparecen dentro de
// una diapositiva. Touying lo ejecuta al principio de cada diapositiva.
#let slide-style(
  self: none,
  body: none,
  text-font: gul-text-font,
  code-font: gul-code-font,
) = {
  // Tipografía base
  set text(
    font: with-font-fallback(text-font, gul-fallback-font),
    size: gul-body-size,
    fill: gul-normal,
    lang: "es",
  )
  set par(justify: false, spacing: 1.1em)

  // Listas
  set list(
    marker: ([#sym.triangle.filled.r], [#sym.triangle.filled.r], [–]),
    indent: 0.85em,
    body-indent: 0.55em,
    spacing: 0.25em,
  )
  set enum(
    numbering: "I",
    indent: 0.85em,
    body-indent: 0.55em,
    spacing: 0.25em,
  )

  // Código
  show: codly.theme("clean", accent: gul-dark)
  show raw.where(block: true): it => {
    set text(
      font: with-font-fallback(code-font, gul-fallback-code-font),
      size: 0.8em,
    )
    codly.new(it)
  }

  // Énfasis y enlaces
  show strong: it => text(weight: "bold", fill: gul-dark, it)
  show link: it => text(fill: gul-normal, it)

  // Tabla de contenidos: sin números de página ni puntos de relleno
  show outline.entry: it => link(
    it.element.location(),
    it.indented(it.prefix(), it.body()),
  )
  show outline.entry.where(level: 1): set text(
    size: 1.15em,
    weight: "bold",
    fill: gul-dark,
  )
  show outline.entry.where(level: 2): set text(fill: gul-normal)

  body
}

// ---------------------------------------------------------------------------
// Tema
// ---------------------------------------------------------------------------
/// Tema de presentaciones para las Jornadas Técnicas del GUL.
///
/// - aspect-ratio (str): Relación de aspecto, `"4-3"` o `"16-9"`.
/// - title (content): Título de la presentación.
/// - short-title (content, auto): Título corto para el pie. Por defecto, el título.
/// - subtitle (content): Subtítulo de la portada.
/// - author (content, array): Autor o autores de la presentación.
/// - socials (content, str): Redes sociales que aparecen en la portada.
/// - institution (content): Nombre de las jornadas.
/// - date (content): Fecha de las jornadas.
/// - url (str): Dirección web que aparece en la portada.
/// - footer-logo (path): Imagen del logo del pie de página.
/// - background-logo (path): Imagen del logo de fondo de la portada.
/// - watermark (content): Marca de agua opcional.
/// - margin (length): Margen interior del contenido.
/// - text-font (str, array): Fuente del texto normal.
/// - code-font (str, array): Fuente de los bloques de código.
/// - extra-configs (array): Configuraciones de Touying que se aplican al final.
#let jornadas-theme(
  aspect-ratio: "4-3",
  title: none,
  short-title: auto,
  subtitle: none,
  author: none,
  socials: none,
  institution: none,
  date: none,
  url: "gul.uc3m.es",
  footer-logo: none,
  background-logo: none,
  watermark: none,
  margin: gul-margin,
  text-font: gul-text-font,
  code-font: gul-code-font,
  // Configuraciones adicionales de Touying, por ejemplo:
  // `extra-configs: (config-colors(primary: blue),)`.
  // Se aplican al final, por lo que pueden sobrescribir el tema.
  extra-configs: (),
  body,
) = {
  let background = if watermark == none {
    none
  } else {
    place(center + horizon, obj-fade(watermark, opacity: 3%))
  }
  // Acepta un autor o una lista de autores.
  let author-content = if type(author) == array { author.join(", ") } else { author }

  // Geometría de la página: el contenido termina antes del pie y el pie
  // ocupa el ancho completo, pegado al borde inferior.
  let bottom-margin = footer-gen-height + margin * 0.6

  // Página: tamaño, márgenes, fondo y pie.
  let page-config = config-page(
    paper: "presentation-" + aspect-ratio,
    margin: (
      x: margin,
      top: margin,
      bottom: bottom-margin,
    ),
    fill: white,
    background: background,
    footer: self => footer-gen(self),
    footer-descent: bottom-margin - footer-gen-height,
  )

  // Diapositivas: cada título `==` crea una diapositiva y cada título `=`
  // crea una diapositiva de sección.
  let slide-config = config-common(
    slide-fn: slide,
    new-section-slide-fn: section-slide,
    zero-margin-footer: true,
  )

  // Tipografía y estilos de los elementos de cada diapositiva.
  let style-config = config-methods(
    init: (self: none, body) => slide-style(
      self: self,
      body: body,
      text-font: text-font,
      code-font: code-font,
    ),
    alert: (self: none, body) => text(fill: black, body),
  )

  // Paleta semántica que Touying pone a disposición del tema.
  let color-config = config-colors(
    primary: gul-dark,
    secondary: gul-normal,
    neutral-light: gul-light,
    neutral-lightest: white,
    neutral-darkest: black,
  )

  // Metadatos de la presentación.
  let info-config = config-info(
    title: title,
    short-title: short-title,
    subtitle: subtitle,
    author: author-content,
    date: date,
    institution: institution,
    footer-logo: footer-logo,
    background-logo: background-logo,
    socials: socials,
    url: url,
  )

  // Las configuraciones adicionales se aplican al final para que puedan
  // sobrescribir cualquiera de las anteriores.
  show: touying-slides.with(
    page-config,
    slide-config,
    style-config,
    color-config,
    info-config,
    ..extra-configs,
  )

  body
}
