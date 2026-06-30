// ============================================================
// CONFIGURACIÓN GLOBAL — UNICARTAGENA TESIS
// ============================================================

#let config(doc) = {
  // ── Página ────────────────────────────────────────────────
  set page(
    paper: "us-letter",
    margin: (left: 3cm, right: 2.5cm, top: 2.5cm, bottom: 2.5cm),
    numbering: "1",
    header: context {
      let page-num = counter(page).get().first()
      if page-num > 1 [
        #set text(size: 9pt, style: "italic")
        #h(1fr) Universidad de Cartagena — Facultad de Ciencias Exactas
      ]
    },
  )

  // ── Tipografía ────────────────────────────────────────────
  set text(
    font: "Times New Roman",
    size: 12pt,
    lang: "es",
    hyphenate: true,
  )

  // Interlineado 1.5
  set par(
    leading: 1.5em,
    justify: true,
    first-line-indent: 1.27cm,
  )

  // ── Encabezados ───────────────────────────────────────────
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    v(1cm)
    set text(size: 14pt, weight: "bold")
    upper(it)
    v(0.5cm)
  }

  show heading.where(level: 2): it => {
    v(0.5cm)
    set text(size: 13pt, weight: "bold")
    it
    v(0.3cm)
  }

  show heading.where(level: 3): it => {
    v(0.3cm)
    set text(size: 12pt, weight: "bold", style: "italic")
    it
    v(0.2cm)
  }

  // ── Figuras y tablas ──────────────────────────────────────
  set figure(placement: none)
  show figure.caption: set text(size: 10pt, style: "italic")

  // ── Ecuaciones ────────────────────────────────────────────
  set math.equation(numbering: "(1)")

  // ── Referencias cruzadas ─────────────────────────────────
  show ref: it => {
    let el = it.element
    if el != none and el.func() == figure {
      let s = if el.kind == image { "Figura" } else { "Tabla" }
      link(el.location())[#s #it.counter.display(el.numbering)]
    } else {
      it
    }
  }

  doc
}
