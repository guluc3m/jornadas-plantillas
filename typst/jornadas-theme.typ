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
        // Logo del GUL
        box(
          width: 100%,
          height: 100%,
          clip: true,
          align(center + horizon, image(info.logo, height: footer-gen-height + 1pt)),
        ),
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
// El contenido se centra verticalmente, igual que hace Beamer por defecto.
#let slide(
  config: (:),
  repeat: auto,
  setting: body => body,
  composer: auto,
  ..bodies,
) = touying-slide-wrapper(self => {
  let heading = utils.display-current-heading(level: 2, depth: self.slide-level)
  let heading-block = if heading == none {
    none
  } else {
    block(
      width: 100%,
      above: 0pt,
      below: 0.55em,
      text(size: 1.3em, weight: "bold", fill: gul-dark, heading),
    )
  }
  let themed-composer = if composer == auto {
    (..bodies) => block(
      width: 100%,
      height: 100%,
      grid(
        columns: (1fr,),
        rows: (auto, 1fr),
        gutter: 0pt,
        heading-block,
        align(left + horizon, components.side-by-side(..bodies)),
      ),
    )
  } else {
    composer
  }
  touying-slide(
    self: self,
    config: config,
    repeat: repeat,
    setting: setting,
    composer: themed-composer,
    ..bodies,
  )
})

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
      place(
        center + horizon,
        obj-fade(image(info.logo, height: size.height * 72%, width: auto), opacity: 30%),
      )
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
          if info.twitter != none and info.twitter != "" {
            link("https://twitter.com/" + info.twitter)[
              #text(fill: gul-normal)[@#info.twitter]
            ]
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
// #gul-block[Un título opcional][Contenido del bloque]
// #gul-block[Contenido del bloque sin título]
#let gul-block(..args) = {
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
        v(0.35em)
      }
      body
    },
  )
}

// ---------------------------------------------------------------------------
// Tema
// ---------------------------------------------------------------------------
#let jornadas-theme(
  aspect-ratio: "4-3",
  title: none,
  short-title: auto,
  subtitle: none,
  author: none,
  author-twitter: none,
  institution: none,
  date: none,
  url: "gul.uc3m.es",
  logo: "img/logo1.png",
  watermark: none,
  margin: gul-margin,
  ..args,
  body,
) = {
  let background = if watermark == none {
    none
  } else {
    place(center + horizon, obj-fade(watermark, opacity: 3%))
  }
  // El pie ocupa el ancho completo y queda pegado al borde inferior.
  let bottom-margin = footer-gen-height + margin * 0.6

  show: touying-slides.with(
    config-page(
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
    ),
    config-common(
      slide-fn: slide,
      new-section-slide-fn: none,
      zero-margin-header: false,
      zero-margin-footer: true,
    ),
    config-methods(
      init: (self: none, body) => {
        set text(font: "CMU Sans Serif", size: gul-body-size, fill: gul-normal, lang: "es")
        set par(justify: false, spacing: 1.1em)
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
        set raw(block: true, theme: none)
        show raw.where(block: true): it => block(
          width: 100%,
          inset: (x: 0.5em, y: 0.3em),
          text(font: "DejaVu Sans Mono", size: 0.8em, it),
        )
        show strong: it => text(weight: "bold", fill: gul-dark, it)
        show link: it => text(fill: gul-normal, it)
        // Tabla de contenidos sin números de página ni puntos de relleno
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
      },
      alert: (self: none, body) => text(fill: black, body),
    ),
    config-colors(
      primary: gul-dark,
      secondary: gul-normal,
      neutral: gul-normal,
      neutral-light: gul-light,
      neutral-lightest: white,
      neutral-darkest: black,
    ),
    config-info(
      title: title,
      short-title: short-title,
      subtitle: subtitle,
      author: author,
      date: date,
      institution: institution,
      logo: logo,
      twitter: author-twitter,
      url: url,
    ),
    ..args,
  )

  body
}
