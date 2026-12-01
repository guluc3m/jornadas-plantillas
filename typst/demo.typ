#import "jornadas-theme.typ": *
#import "@preview/tiaoma:0.4.0"

// Logos usados en toda la presentación
#let footer-logo = "img/gul-logo-tr.png"
#let background-logo = "img/gul-logo.svg"

// URL con los recursos a enlazar en la presentacion
#let url_recursos = "https://github.com/guluc3m/jornadas-plantillas"

#show: jornadas-theme.with(
  title: [Presenteando en Typst],
  subtitle: [
    Las mejores transparencias de la historia
  ],
  author: [GUL],
  socials: link("https://twitter.com/guluc3m")[\@guluc3m],
  institution: [XXXVI Jornadas Técnicas del GUL],
  date: [Febrero 2027],
  footer-logo: footer-logo,
  background-logo: background-logo,
)

#title-slide()

// ---------------------------------------------------------------------------
// QR con las transparencias o algún recurso a enlazar
// ---------------------------------------------------------------------------
#gul-block(subtitle: link(url_recursos))[Transparencias][
  #align(center, tiaoma.qrcode(
    url_recursos,
    fill: cmyk(0%, 0%, 0%, 100%),
    width: 8cm,
  ))
]

// ---------------------------------------------------------------------------
// Tabla de contenidos
// ---------------------------------------------------------------------------
#outline-slide()

// ---------------------------------------------------------------------------
// La demo empieza aquí
// ---------------------------------------------------------------------------
= Demo

== Texto
Lorem ipsum dolor sit amet, consectetur adipisicing elit, sed do eiusmod tempor
incididunt ut labore et dolore magna aliqua.

== Lista
- Point A
- Point B
  - part 1
  - part 2
- Point C
- Point D

== Lista numerada
+ Point A
+ Point B
  #enum(numbering: "i")[part 1][part 2]
+ Point C
+ Point D

== Columnas
#grid(
  columns: (1fr, 1fr),
  gutter: 2.5em,
  [
    Lorem ipsum dolor sit amet, consectetur adipisicing elit, sed do eiusmod
    tempor incididunt ut labore et dolore magna aliqua.
  ],
  [
    Lorem ipsum dolor sit amet, consectetur adipisicing elit, sed do eiusmod
    tempor incididunt ut labore et dolore magna aliqua.
  ],
)

== Bloques y código
#gul-block[Este código no tiene sentido][
  ```python
  for i in range(1, 5):
    print(i)
  else:
    print("The for loop is over")
  ```
]

== Imágenes
#figure(
  image(background-logo, width: 28%),
  caption: [Logo del GUL],
  numbering: none,
)

Lorem ipsum dolor sit amet, consectetur adipisicing elit, sed do eiusmod tempor
incididunt ut labore et dolore magna aliqua.

== Tablas
#figure(
  table(
    columns: 5,
    stroke: 0.4pt + gul-normal,
    inset: (x: 0.7em, y: 0.25em),
    align: center,
    [Name], [Swim], [Cycle], [Run], [Total],
    [John T], [13:04], [24:15], [18:34], [55:53],
    [Norman P], [8:00], [22:45], [23:02], [53:47],
    [Alex K], [14:00], [28:00], [n/a], [n/a],
    [Sarah H], [9:22], [21:10], [24:03], [54:35],
  ),
  caption: [Tiempos],
  numbering: none,
)

== Imágenes y bloques en columnas
#grid(
  columns: (1fr, 1.15fr),
  gutter: 2.5em,
  align: horizon,
  figure(
    image(background-logo, width: 55%),
    caption: [Logo del GUL],
    numbering: none,
  ),
  gul-block[Pueden unirse varios elementos en una misma diapositiva][
    ```python
    for i in range(1, 5):
      print(i)
    else:
      print("The for loop is over")
    ```
  ],
)

== Gráficas

// Taken from the thesis template, see:
// https://github.com/guluc3m/uc3m-thesis-typst/blob/main/template/report.typ

#import "@preview/lilaq:0.6.0" as lq

#let x = lq.linspace(0, 20)

#grid(
  columns: (1fr, 1fr),
  gutter: 2cm,
  align: center,
  lq.diagram(
    lq.plot(x, x => calc.sin(x + 0.541)),
    width: 7cm,
    height: 4cm,
  ),
  lq.diagram(
    lq.plot(
      (3, 6, 10, 16),
      (5, 3, 4, 2),
      mark: "o",
      color: red,
    ),
  ),
)


#lq.diagram(
  xaxis: (
    ticks: ("Apples", "Bananas", "Kiwis", "Mangos", "Papayas")
      .map(rotate.with(-45deg, reflow: true))
      .map(align.with(right))
      .enumerate(),
    subticks: none,
  ),
  lq.bar(range(5), (5, 3, 4, 2, 1)),
)
