#import "jornadas-theme.typ": *

#show: jornadas-theme.with(
  title: [Demo],
  subtitle: [
    Basada en la demo de introducción a Beamer de ShareLaTeX.com \
    y el tema Simple por Facundo Muñoz
  ],
  author: [GUL],
  author-twitter: "guluc3m",
  institution: [XXXV Jornadas Técnicas del GUL],
  date: [Abril 2023],
  logo: "img/logo1.png",
)

#title-slide()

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
  image("img/logo1.png", width: 28%),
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
    image("img/logo1.png", width: 55%),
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
