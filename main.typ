// ============================================================
// PLANTILLA DE TESIS — UNIVERSIDAD DE CARTAGENA
// Facultad de Ciencias Exactas y Naturales
// Typst template — Autor: EddiazOS
// ============================================================

#import "template/config.typ": *
#import "portada.typ": portada
#import "template/preliminares.typ": dedicatoria, agradecimientos, resumen_es, resumen_en

// ── DATOS DE LA TESIS ──────────────────────────────────────
#let info = (
  titulo:    "Título de la Tesis de Pregrado",
  subtitulo: "",          // Dejar vacío si no aplica
  autor:     "Nombre Completo del Autor",
  codigo:    "Código estudiantil",
  director:  "Nombre del Director",
  codirector: "",         // Dejar vacío si no aplica
  programa:  "Programa Académico",
  facultad:  "Facultad de Ciencias Exactas y Naturales",
  universidad: "Universidad de Cartagena",
  ciudad:    "Cartagena de Indias",
  anio:      "2026",
  modalidad: "Trabajo de Grado",  // o "Proyecto de Investigación"
)
// ───────────────────────────────────────────────────────────

#show: doc => config(doc)

// Portada
#portada(info)

// Páginas preliminares (numeración romana)
#set page(numbering: "i")
#counter(page).update(1)

#include "template/preliminares.typ"

// Tablas de contenido
#outline(
  title: [Tabla de Contenido],
  indent: auto,
  depth: 3,
)
#pagebreak()

#outline(
  title: [Lista de Figuras],
  target: figure.where(kind: image),
)
#pagebreak()

#outline(
  title: [Lista de Tablas],
  target: figure.where(kind: table),
)
#pagebreak()

// Cuerpo del documento (numeración arábiga)
#set page(numbering: "1")
#counter(page).update(1)

#include "capitulos/01_introduccion.typ"
#include "capitulos/02_marco_teorico.typ"
#include "capitulos/03_metodologia.typ"
#include "capitulos/04_resultados.typ"
#include "capitulos/05_conclusiones.typ"

// Referencias
#pagebreak()
#bibliography("referencias.bib", style: "apa", title: "Referencias")
