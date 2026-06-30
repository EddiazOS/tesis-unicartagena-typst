// ============================================================
// ESTILOS ADICIONALES — UNICARTAGENA TESIS
// ============================================================

// Estilo para cuadros / tablas con caption arriba (ICONTEC)
#let tabla(caption: "", ..args) = figure(
  kind: table,
  caption: caption,
  table(..args),
)

// Estilo para notas al pie de tabla
#let nota-tabla(contenido) = block(
  width: 100%,
  inset: (top: 4pt),
  stroke: (top: 0.5pt),
  text(size: 10pt)[*Nota.* #contenido]
)

// Bloque de cita larga (> 40 palabras, APA 7)
#let cita-larga(contenido) = block(
  inset: (left: 1.27cm),
  below: 1em,
  above: 1em,
  text(size: 12pt)[#contenido]
)

// Definición / glosario
#let definicion(termino, definicion) = [
  #text(weight: "bold")[#termino:] #definicion
]
