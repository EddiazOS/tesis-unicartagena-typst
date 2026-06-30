// ============================================================
// PORTADA — UNIVERSIDAD DE CARTAGENA
// ============================================================

#let portada(info) = {
  set page(
    paper: "us-letter",
    margin: (left: 3cm, right: 2.5cm, top: 2.5cm, bottom: 2.5cm),
    numbering: none,
  )

  set align(center)

  // ── Encabezado institucional ──────────────────────────────
  grid(
    columns: (1fr, 3fr, 1fr),
    column-gutter: 10pt,
    align: (center + horizon),
    // Escudo Unicartagena
    image("assets/escudo_unicartagena.svg", width: 2.2cm),
    // Texto institucional
    stack(
      spacing: 4pt,
      text(weight: "bold", size: 13pt)[UNIVERSIDAD DE CARTAGENA],
      text(size: 11pt)[#info.facultad],
      text(size: 10pt)[#info.programa],
    ),
    // Escudo Facultad
    image("assets/escudo_ciencias_exactas.svg", width: 2.2cm),
  )

  v(2cm)
  line(length: 100%, stroke: 1.5pt + rgb("#1a1a2e"))
  v(1.5cm)

  // ── Título ───────────────────────────────────────────────
  text(weight: "bold", size: 16pt, fill: rgb("#1a1a2e"))[
    #upper(info.titulo)
  ]

  if info.subtitulo != "" {
    v(0.5cm)
    text(size: 13pt, style: "italic")[#info.subtitulo]
  }

  v(1.5cm)
  line(length: 100%, stroke: 1.5pt + rgb("#1a1a2e"))
  v(1.5cm)

  // ── Modalidad ────────────────────────────────────────────
  text(size: 12pt)[
    #info.modalidad presentado como requisito parcial\
    para optar al título de ...
  ]

  v(1.5cm)

  // ── Autor ────────────────────────────────────────────────
  align(left)[
    #grid(
      columns: (auto, 1fr),
      column-gutter: 8pt,
      row-gutter: 6pt,
      text(weight: "bold")[Autor:], text[#info.autor],
      text(weight: "bold")[Código:], text[#info.codigo],
      text(weight: "bold")[Director:], text[#info.director],
      ..if info.codirector != "" {
        (text(weight: "bold")[Codirector:], text[#info.codirector])
      } else { () },
    )
  ]

  v(1fr)

  // ── Pie de página de portada ─────────────────────────────
  align(center)[
    text(size: 11pt, weight: "bold")[#info.ciudad, Colombia]\
    text(size: 11pt)[#info.anio]
  ]

  pagebreak()
}
