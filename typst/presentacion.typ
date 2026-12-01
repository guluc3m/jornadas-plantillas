#import "jornadas-theme.typ": *

// Edición y fecha de las Jornadas
#let edicion = "XXXV"
#let fecha = "Abril 2023"

// Logos usados en toda la presentación
#let footer-logo = "img/gul-logo-tr.png"
#let background-logo = "img/gul-logo.svg"

// URL con los recursos a enlazar en la presentacion
#let url_recursos = "https://github.com/guluc3m/jornadas-plantillas"


#show: jornadas-theme.with(
  title: [Tu título], // Título de la presentación
  subtitle: [Tu subtítulo], // Subtítulo (puedes dejarlo vacío con [])
  author: [Tu nombre], // Uno o varios autores: [Nombre] o ([Nombre 1], [Nombre 2])
  socials: "@TuUsuario", // Tus redes sociales (texto o enlace)
  institution: [#edicion Jornadas Técnicas del GUL],  
  date: fecha, // Fecha de las Jornadas
  footer-logo: footer-logo,
  background-logo: background-logo,
)

// Portada (no tocar)
#title-slide()

// ---------------------------------------------------------------------------
// La presentación empieza aquí. Puedes dejar la primera diapositiva tal cual
// o sustituirla por tu propio contenido.
// ---------------------------------------------------------------------------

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

// Tabla de contenidos (puedes eliminar esta línea si no la quieres)
#outline-slide()

// Cada título de nivel 2 (`==`) crea una diapositiva. Los títulos de nivel 1
// (`=`) crean secciones que aparecen en la tabla de contenidos.
= Sección

== Primera diapositiva

// Escribe aquí el contenido de tu presentación.
